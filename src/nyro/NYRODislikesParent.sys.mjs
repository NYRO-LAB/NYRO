// SPDX-License-Identifier: MPL-2.0
import { watchedVideo } from "./NYRODislikes.sys.mjs";

const lazy = {};
ChromeUtils.defineESModuleGetters(lazy, {
  clearTimeout: "resource://gre/modules/Timer.sys.mjs",
  setTimeout: "resource://gre/modules/Timer.sys.mjs",
});

const pref = "nyro.youtube.dislikes";
const endpoint = "https://returnyoutubedislikeapi.com/votes?videoId=";
const timeout = 8_000;
const lifetime = 10 * 60_000;
const capacity = 64;
const perMinute = 60;
const perDay = 10_000;
const dayMs = 86_400_000;
const quotaPref = "nyro.youtube.dislikes.quota";

export function readCount(data, video) {
  if (data?.id !== video || data.deleted || !Number.isSafeInteger(data.dislikes) || data.dislikes < 0) {
    return null;
  }
  // Unknown videos are returned with every value set to zero.
  return data.dislikes || data.likes || data.viewCount ? data.dislikes : null;
}

export class VoteStore {
  #cache = new Map();
  #pending = new Map();
  #started = [];
  #retryAt = 0;
  #request;
  #now;
  #prefs;
  #day = -1;
  #used = 0;

  constructor(request, now = Date.now, prefs = null) {
    this.#request = request;
    this.#now = now;
    this.#prefs = prefs;
    const saved = prefs?.getStringPref(quotaPref, "");
    if (saved && /^\d{1,8}:\d{1,5}$/.test(saved)) {
      [this.#day, this.#used] = saved.split(":").map(Number);
    }
  }

  #reserve() {
    const now = this.#now();
    if (now < this.#retryAt) return false;
    this.#started = this.#started.filter(time => now - time < 60_000);
    if (this.#started.length >= perMinute) return false;

    const day = Math.floor(now / dayMs);
    if (day > this.#day) {
      this.#day = day;
      this.#used = 0;
    }
    if (this.#used >= perDay) return false;

    // Reserve before starting I/O. Only the UTC day and total survive a restart.
    this.#used++;
    this.#prefs?.setStringPref(quotaPref, `${this.#day}:${this.#used}`);
    this.#started.push(now);
    return true;
  }

  get(video) {
    const saved = this.#cache.get(video);
    if (saved && saved.expires > this.#now()) return Promise.resolve(saved.count);
    this.#cache.delete(video);
    const pending = this.#pending.get(video);
    if (pending) return pending.promise;
    if (!this.#reserve()) return Promise.resolve(null);

    const controller = new AbortController();
    const promise = this.#load(video, controller).finally(() => {
      if (this.#pending.get(video)?.controller === controller) this.#pending.delete(video);
    });
    this.#pending.set(video, { controller, promise });
    return promise;
  }

  clear() {
    for (const { controller } of this.#pending.values()) controller.abort();
    this.#pending.clear();
    this.#cache.clear();
  }

  async #load(video, controller) {
    try {
      const response = await this.#request(endpoint + video, controller);
      if (controller.signal.aborted) return null;
      if (response.status === 429) {
        const retry = response.headers.get("Retry-After");
        const now = this.#now();
        const until = /^\d+$/.test(retry) ? now + Number(retry) * 1000 : Date.parse(retry);
        this.#retryAt = Math.max(this.#retryAt, now + 60_000, Number.isFinite(until) ? until : 0);
        return null;
      }
      if (!response.ok) return null;
      const count = readCount(await response.json(), video);
      if (controller.signal.aborted) return null;
      if (this.#cache.size >= capacity) this.#cache.delete(this.#cache.keys().next().value);
      this.#cache.set(video, { count, expires: this.#now() + lifetime });
      return count;
    } catch {
      return null;
    }
  }
}

async function request(url, controller) {
  const timer = lazy.setTimeout(() => controller.abort(), timeout);
  try {
    const response = await fetch(url, {
      cache: "no-store", credentials: "omit", redirect: "error",
      referrerPolicy: "no-referrer", signal: controller.signal,
    });
    // Read the body here so that the timeout covers it.
    const body = response.ok ? await response.json() : null;
    return { ok: response.ok, status: response.status, headers: response.headers, json: () => body };
  } finally {
    lazy.clearTimeout(timer);
  }
}

let votes;

export function clearDislikes() {
  votes?.clear();
}

export class NYRODislikesParent extends JSWindowActorParent {
  receiveMessage({ name, data }) {
    if (name !== "NYRODislikes:Get" || typeof data !== "string" ||
        !Services.prefs.getBoolPref(pref, false)) return null;

    const context = this.browsingContext;
    const manager = this.manager;
    if (context?.usePrivateBrowsing !== false || context.top !== context ||
        !context.isActive || context.currentWindowGlobal !== manager ||
        manager.documentPrincipal?.originNoSuffix !== "https://www.youtube.com") {
      return null;
    }
    const video = watchedVideo(context.currentURI?.spec);
    if (!video || video !== data || watchedVideo(manager.documentURI?.spec) !== video) return null;

    votes ??= new VoteStore(request, Date.now, Services.prefs);
    return votes.get(video);
  }
}

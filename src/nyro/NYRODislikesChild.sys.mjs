// SPDX-License-Identifier: MPL-2.0
import { watchedVideo } from "./NYRODislikes.sys.mjs";

const pref = "nyro.youtube.dislikes";

// YouTube rounds down, 1999 is shown as 1.9K.
export function formatCount(count, lang) {
  const options = { notation: "compact", roundingMode: "floor" };
  try {
    return new Intl.NumberFormat(lang || undefined, options).format(count);
  } catch {
    // The language comes from the page and may not be a valid tag.
    return new Intl.NumberFormat(undefined, options).format(count);
  }
}

export function countSheet(text) {
  // Escape every character, the string can then never end early.
  const value = Array.from(text, c => "\\" + c.codePointAt(0).toString(16) + " ").join("");
  const button = "ytd-watch-metadata dislike-button-view-model button";
  return "data:text/css;charset=utf-8," + encodeURIComponent(
    `${button} { width: auto !important; padding-inline: 12px 16px !important; }
${button}::after { content: "${value}" !important; margin-inline-start: 6px !important; white-space: nowrap !important; }`
  );
}

export class NYRODislikesChild extends JSWindowActorChild {
  #current = null;
  #sheet = null;

  handleEvent({ type, persisted }) {
    if (type === "yt-navigate-start" || type === "pagehide") {
      this.#clear();
    } else if (type !== "pageshow" || persisted) {
      this.#update();
    }
  }

  didDestroy() {
    // Disabling the preference unregisters the actor even on a live page.
    this.#clear();
  }

  #clear() {
    this.#current = null;
    if (!this.#sheet) return;
    try {
      const utils = this.contentWindow?.windowUtils;
      utils?.removeSheetUsingURIString(this.#sheet, utils.USER_SHEET);
    } catch {
      // The window may already be gone.
    }
    this.#sheet = null;
  }

  async #update() {
    if (this.document?.hidden) return;
    const video = Services.prefs.getBoolPref(pref, false)
      ? watchedVideo(this.document?.location.href)
      : null;
    if (video && this.#current?.video === video) return;
    this.#clear();
    if (!video) return;

    // A → B → A can have two pending queries for the same ID.
    const current = { video };
    this.#current = current;
    try {
      const count = await this.sendQuery("NYRODislikes:Get", video);
      if (this.#current !== current) return;
      if (count === null || !Services.prefs.getBoolPref(pref, false) ||
          watchedVideo(this.document?.location.href) !== video) {
        this.#clear();
        return;
      }
      const utils = this.contentWindow.windowUtils;
      const sheet = countSheet(formatCount(count, this.document.documentElement.lang));
      utils.loadSheetUsingURIString(sheet, utils.USER_SHEET);
      this.#sheet = sheet;
    } catch {
      if (this.#current === current) this.#clear();
    }
  }
}

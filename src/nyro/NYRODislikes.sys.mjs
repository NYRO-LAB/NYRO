// SPDX-License-Identifier: MPL-2.0
export function watchedVideo(href) {
  if (typeof href !== "string") return null;
  const url = URL.parse(href);
  if (url?.origin !== "https://www.youtube.com" || url.pathname !== "/watch") return null;
  const ids = url.searchParams.getAll("v");
  return ids.length === 1 && /^[\w-]{11}$/.test(ids[0]) ? ids[0] : null;
}

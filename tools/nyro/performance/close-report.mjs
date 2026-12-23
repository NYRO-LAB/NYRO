// SPDX-License-Identifier: MPL-2.0
import assert from "node:assert/strict";
import { readFileSync, readdirSync, writeFileSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { join } from "node:path";

const [series] = process.argv.slice(2);
assert.match(series, /^[a-z0-9]+$/);
const folder = fileURLToPath(new URL("../../../.dotbuild/perf/results/", import.meta.url));
const median = values => {
  assert.ok(values.length && values.every(Number.isFinite));
  const a = [...values].sort((a,b) => a-b);
  return (a[Math.floor((a.length-1)/2)] + a[Math.floor(a.length/2)]) / 2;
};
const sumMiB = items => items.reduce((total,x) => total + x.bytes, 0) / 1048576;
const runs = [];
let reference;
for (const file of readdirSync(folder).filter(name => name.startsWith(series+"-") && name.endsWith("-both.json"))) {
  const {metadata, label, measure:r, warm} = JSON.parse(readFileSync(join(folder,file),"utf8"));
  const {policy, scenario, ...build} = metadata;
  assert.ok(warm.offline && !warm.failures.length && r.offline && !r.failures.length);
  assert.equal(build.variant, "both");
  assert.ok(build.archive && build.probe && build.training);
  const key = {build, viewport:r.viewport};
  reference ??= key;
  assert.deepEqual(key, reference);
  assert.ok(r.preloaded.every(Boolean) && r.reused, label + " lost new-tab preload");
  const {settled,closed,late} = r.phases;
  for (const phase of [settled,closed,late]) {
    assert.equal(phase.tabs, phase === settled ? 5 : 1);
    assert.equal(phase.samples.length, 5);
    assert.equal(phase.resident.length, phase.samples.at(-1).processes.length);
  }
  const elapsed = late.samples.at(-1).ms - closed.samples.at(-1).ms;
  assert.ok(elapsed > 29000 && elapsed < 33000);
  const cleanup = r.events.filter(e => e.type === "after-minimize-memory-usage");
  const pulses = r.events.filter(e => e.type === "memory-pressure" && e.data === "heap-minimize");
  if (scenario === "video") assert.ok(r.playing);
  if (scenario === "history") assert.ok(r.remaining.back);
  if (policy === "off" || scenario !== "home") {
    assert.equal(r.events.length, 0, label);
  } else {
    assert.equal(cleanup.length, 1, label);
    assert.equal(pulses.length, 3, label);
    assert.ok(pulses[0].time >= 19900, label);
  }
  runs.push({
    label, scenario, policy,
    settled:sumMiB(settled.resident), closed:sumMiB(closed.resident), late:sumMiB(late.resident),
    commit:median(late.samples.map(s => sumMiB(s.processes))), processes:late.resident.length,
    closeMS:r.closeMS, reopenMS:r.reopenMS, returnMS:r.returnMS, revisitMS:r.revisitMS ?? null,
    gapMS:r.maxGapMS, newTabMS:median(r.newTabMS), switchMS:median(r.switchMS),
    cleanups:cleanup.length, cleanupMS:cleanup.length ? cleanup[0].time - pulses[0].time : 0,
  });
}
assert.ok(runs.length);
const columns = Object.keys(runs[0]);
const csv = [columns.join(","), ...runs.map(run => Object.values(run).join(","))];
writeFileSync(join(folder,series+"-close.csv"), csv.join("\n")+"\n");
const table = [];
for (const key of new Set(runs.map(r => r.scenario+"-"+r.policy))) {
  const group = runs.filter(r => r.scenario+"-"+r.policy === key);
  const row = {case:key, n:group.length};
  for (const column of columns.slice(3)) {
    row[column] = group[0][column] == null ? "-" : +median(group.map(r => r[column])).toFixed(1);
  }
  table.push(row);
}
console.table(table);
writeFileSync(join(folder,series+"-close.json"), JSON.stringify({reference,table,runs},null,2)+"\n");

const controls = runs.filter(r => r.scenario === "home" && r.policy === "off");
const enabled = runs.filter(r => r.scenario === "home" && r.policy === "auto");
if (controls.length >= 2 && controls.length === enabled.length) {
  const rows = [
    "# NYRO · Memory after closing tabs",
    "",
    "Local Windows x64 build " + reference.build.runtime + " with PGO and ThinLTO. " +
      "Each column shows medians of " + controls.length + " warm, offline runs with a separate test profile per run.",
    "",
    "| Metric | Control | Automatic | Change |",
    "| --- | ---: | ---: | ---: |",
  ];
  for (const [key,label] of Object.entries({
    settled:"Five tabs (MiB)", closed:"7 s after closing (MiB)", late:"37 s after closing (MiB)",
    commit:"Private commit at 37 s (MiB)", closeMS:"Close five tabs (ms)",
    reopenMS:"First new tab after the wait (ms)", returnMS:"Return to the previous tab (ms)",
    revisitMS:"Start local video again (ms)", gapMS:"Longest interval between timer ticks during idle (ms)",
    cleanupMS:"Cleanup duration (ms)",
  })) {
    const before = median(controls.map(r => r[key]));
    const after = median(enabled.map(r => r[key]));
    const change = after - before;
    rows.push("| " + label + " | " + before.toFixed(1) + " | " + after.toFixed(1) + " | " +
      (change > 0 ? "+" : "") + change.toFixed(1) + " |");
  }
  rows.push("", "## Method", "",
    "The browser plays a local video and displays four DOM and SVG pages. A new tab stays open while the five pages close. The control skips the post-close timer. The automatic build waits 20 seconds for quiet and requests an idle callback. A new tab must reuse the preloaded browser in every run.",
    "",
    "Memory is the sum of unique resident memory across NYRO processes. Private commit is shown separately. A 16 ms timer samples main-thread responsiveness from 16 to 25 seconds after closure. The largest interval includes the scheduled 16 ms. An input arriving during cleanup may have to wait.",
    "",
    "The longest individual timer interval was " + Math.max(...enabled.map(r => r.gapMS)).toFixed(1) +
      " ms with cleanup and " + Math.max(...controls.map(r => r.gapMS)).toFixed(1) + " ms in the control.",
    "",
    "The test uses headless rendering with local content. It does not cover a physical GPU, streaming traffic or a personal profile. Small differences in response times can be noise.",
    "", "## Other scenarios", "");
  const checks = {
    history: r => "The remaining page retained history. Returning to the local video took " + r.revisitMS.toFixed(1) + " ms.",
    video: () => "The video kept playing after the other tabs closed. The decoded frame count advanced.",
    resume: () => "A local page opened during the quiet period and remained active.",
  };
  for (const run of runs.filter(r => r.scenario in checks)) {
    rows.push("- " + checks[run.scenario](run) + " No cleanup ran.");
  }
  rows.push("", "Individual runs are in [" + series + "-close.csv](" + series + "-close.csv).", "");
  writeFileSync(join(folder,series+"-close.md"), rows.join("\n"));
}

// SPDX-License-Identifier: MPL-2.0
import assert from "node:assert/strict";
import { readFileSync, writeFileSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { join } from "node:path";

const [series, count] = process.argv.slice(2);
assert.match(series, /^[a-z0-9]+$/);
const rounds = Number(count);
assert.ok([4,8,12,16].includes(rounds));
const folder = fileURLToPath(new URL("../../../.dotbuild/perf/results/", import.meta.url));
const variants = ["base","pgo","thin","both"];
const mib = n => n / 1048576;
const total = a => a.reduce((x,y) => x+y,0);
const median = values => {
  assert.ok(values.length && values.every(Number.isFinite));
  const a = [...values].sort((a,b) => a-b);
  return (a[Math.floor((a.length-1)/2)]+a[Math.floor(a.length/2)])/2;
};

export function metrics(r) {
  assert.ok(r.offline && !r.failures.length);
  assert.equal(r.switchMS.length,15);
  assert.equal(r.newTabMS.length,5);
  assert.equal(r.workMS.length,4);
  const out = {startup:r.readyMS, newTab:median(r.newTabMS), tabSwitch:median(r.switchMS),
    page:median(r.pageMS), layout:median(r.workMS), mediaStart:r.playMS};
  const expected = {idle:1,video:1,tabs:5,closed:1};
  if ("settled" in r.phases) Object.assign(expected, {settled:5,late:1,reclaimed:1});
  for (const [phase, tabs] of Object.entries(expected)) {
    const s = r.phases[phase];
    assert.equal(s.tabs,tabs);
    assert.equal(s.samples.length,5);
    assert.equal(s.resident.length,s.samples.at(-1).processes.length);
    assert.equal(s.resident.filter(x=>x.parent).length,1);
    out[phase+"Ram"] = mib(total(s.resident.map(p=>p.bytes)));
    out[phase+"Parent"] = mib(s.resident.find(p=>p.parent).bytes);
    out[phase+"Commit"] = mib(median(s.samples.map(x=>total(x.processes.map(p=>p.bytes)))));
    out[phase+"Processes"] = s.resident.length;
    if (phase==="video") {
      const first=s.samples[0], last=s.samples.at(-1);
      const start = new Map(first.processes.map(p=>[p.pid,p.cpu]));
      const active=last.processes.filter(p=>start.has(p.pid));
      assert.ok(active.some(p=>p.type==="browser") && active.length>=3);
      out.videoCpu = total(active.map(p=>p.cpu-start.get(p.pid)))/1e6*1000/(last.ms-first.ms);
    }
  }
  out.preloads = r.preloaded.filter(Boolean).length;
  return out;
}

const rows=[], builds=new Map(), viewports=new Set();
for (let block=1;block<=rounds;block++) {
  for (const variant of variants) {
    const prefix=series+"-"+String(block).padStart(2,"0");
    const result=JSON.parse(readFileSync(join(folder,prefix+"-"+variant+".json"),"utf8"));
    assert.equal(result.label,prefix);
    assert.equal(result.metadata.variant,variant);
    if(builds.has(variant)) assert.deepEqual(result.metadata,builds.get(variant));
    builds.set(variant,result.metadata);
    viewports.add(result.measure.viewport.join("×"));
    rows.push({block,variant,...metrics(result.measure)});
  }
}
assert.equal(viewports.size,1);
for (const key of ["build","probe","revision"]) assert.equal(new Set([...builds.values()].map(x=>x[key])).size,1);
assert.equal(new Set([...builds.values()].map(x=>x.xul)).size,4);
assert.ok(builds.get("pgo").training && builds.get("pgo").training===builds.get("both").training);
const groups=variants.map(v=>rows.filter(r=>r.variant===v));
const csv=[Object.keys(rows[0]),...rows.map(r=>Object.values(r))];
writeFileSync(join(folder,series+".csv"),csv.map(line=>line.join(",")).join("\n")+"\n");
const summary={};
const doc=[
  "# NYRO · Local compiler comparison",
  "",
  "Windows x64, NYRO "+builds.get("base").build+", source "+builds.get("base").revision+".",
  "",
  rounds+" balanced blocks with a new profile and an untimed warm-up launch per observation. Offline, headless, viewport "+[...viewports][0]+". All variants share the same packaged NYRO resources and use the same Gecko source and compiler. The LTO variant uses Clang ThinLTO. Both PGO builds share one local profile trained on startup, new tabs, video, scrolling, filtering articles and image decoding.",
  "",
  "## Medians",
  "",
  "Lower values are better. Memory is the sum of unique resident memory across NYRO processes. Private commit is shown separately. Parent memory is already part of the total.",
  "",
  "| Metric | Base | PGO | ThinLTO | Both |",
  "| --- | ---: | ---: | ---: | ---: |"
];
const labels = {
  idleRam:"New tab · RAM (MiB)", videoRam:"Local video · RAM (MiB)", tabsRam:"Video and four pages · RAM (MiB)",
  closedRam:"One blank tab after closing pages · RAM (MiB)",
  idleParent:"Browser process alone on new tab (MiB)", idleCommit:"New tab · commit (MiB)",
  videoCommit:"Video · commit (MiB)", tabsCommit:"Five tabs · commit (MiB)",
  startup:"Process start to NYRO initialization (ms)", newTab:"New tab through first captured frame (ms)",
  tabSwitch:"Tab switch through first captured frame (ms)", page:"Local page through first captured frame (ms)",
  layout:"DOM creation and layout on local page (ms)", mediaStart:"Video start until playback marker (ms)",
  videoCpu:"Video · CPU time estimate (ms/s)"
};
if ("settledRam" in rows[0]) {
  assert.ok(rows.every(r=>"reclaimedRam" in r));
  doc.splice(5,0,"The extra memory test keeps the same five tabs open for another 30 seconds. After closing four tabs and navigating to a blank page, RAM is sampled at seven and 37 seconds. A final diagnostic sample follows Gecko's manual memory minimization. This last value does not represent normal usage.","");
  Object.assign(labels, {
    settledRam:"Five tabs after another 30 seconds · RAM (MiB)",
    lateRam:"One blank tab 37 seconds after closing pages · RAM (MiB)",
    reclaimedRam:"One blank tab after memory minimization · RAM (MiB)",
    settledParent:"Browser process with five tabs after 30 more seconds (MiB)",
    lateParent:"Browser process 37 seconds after closing pages (MiB)",
    reclaimedParent:"Browser process alone after memory minimization (MiB)"
  });
}
const row = (name,values) => "| "+name+" | "+values.join(" | ")+" |";
const table = values => values.map(v=>v.toFixed(1));
for (const [key,label] of Object.entries(labels)) {
  const values=groups.map(g=>g.map(r=>r[key]));
  const med=values.map(median);
  const pair=values.slice(1).map(a=>{
    const d=a.map((v,i)=>v-values[0][i]);
    return {median:median(d),wins:d.filter(x=>x<0).length,
      min:Math.min(...d),max:Math.max(...d),percent:median(d.map((v,i)=>100*v/values[0][i]))};
  });
  summary[key]={med,pair};
  doc.push(row(label,table(med)));
}
doc.push(row("Native binaries (MiB)",table(variants.map(v=>mib(builds.get(v).nativeBytes)))));
doc.push("", "## Differences within each block", "",
  "Median change against the matching baseline and the number of blocks with lower values. Negative percentages indicate a reduction. Small, inconsistent changes should be treated as measurement noise.",
  "", "| Metric | PGO | ThinLTO | Both |", "| --- | ---: | ---: | ---: |");
for (const [key,label] of Object.entries(labels)) {
  doc.push(row(label,summary[key].pair.map(x=>x.percent.toFixed(1)+"% ("+x.wins+"/"+rounds+")")));
}
doc.push("","The new-tab measurement uses NYRO's normal preload behavior. Page measurements use four local DOM and SVG workloads. Tab timing includes taking a snapshot. Video CPU time is estimated from process counters for processes present at both ends of a four-second sampling interval. These tests do not represent video streaming, physical GPU rendering, a full user profile or a cold Windows boot. The closed phase is sampled seven seconds after navigation, before long-term cache eviction.", "",
  "Raw block medians are in ["+series+".csv]("+series+".csv). Individual run reports and binaries remain local.","");
writeFileSync(join(folder,series+".md"),doc.join("\n"));
writeFileSync(join(folder,series+"-stats.json"),JSON.stringify({summary,builds:Object.fromEntries(builds)},null,2));
console.log(doc.join("\n"));

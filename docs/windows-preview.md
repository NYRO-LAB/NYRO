# Windows preview

NYRO for Windows x64 builds [Firefox 162.0.1](https://archive.mozilla.org/pub/firefox/releases/162.0.1/source/) with this repository's [Zen-derived](https://github.com/zen-browser/desktop/tree/74e8945911ee5bbbda32d31e25c6ca128751d024) patches and NYRO sources. The previously published 0.1.3a preview used a different packaging process. Keep its artifacts separate.

## Build locally

Use a fresh Git checkout at a short path without spaces on an NTFS volume. Install PowerShell 7, Git, 7-Zip with NSIS support, rustup, and a Windows x64 MinGW-w64 toolchain with gcc and windres. The build also needs the .NET Framework 4 compiler included with Windows. Allow substantial free disk space for the Firefox source and object trees.

```powershell
pwsh -NoProfile -File tools/nyro/Source.ps1 -Jobs 8
```

Setup downloads pinned MozillaBuild and Node archives, locked npm and Cargo dependencies, and Rust toolchains into the checkout. Import checks the Firefox source SHA-512, extracts the source, prepares preferences, applies the patch set and imports pinned Mozilla localizations. Configure uses Mozilla's toolchain bootstrap, including compilers and the Windows SDK. Do not substitute an installed browser for build inputs.

Stages can also be run individually using `-Stage Setup`, `Import`, `Check`, `Configure`, `Build` and `Package`, in that order. Import requires a fresh engine directory. Resume a failed build using its stage. Use a fresh checkout after changing the source pins, import process or patches. Check validates selected invariants and cannot detect every stale file.

The package stage builds Firefox's multilingual package, checks the executable against the compiler output and assembles the NYRO launcher, update helper and UI under `dist\source\package-<BuildID>`. The user profile remains under `%APPDATA%\Foxxz` for compatibility. Use the isolated verification commands below for testing. A new Gecko build needs a clean output directory. Preserve old outputs separately.

## PGO and ThinLTO

The optimized Windows preview uses the `both` build from `tools/nyro/performance`. On a fresh checkout, build the standard package first. Compile the instrumented engine with `Compile.ps1 -Variant train`, run `Train.ps1` once with its offline test pages, then build with `Compile.ps1 -Variant both`. Keep the same training profile for comparisons. The build scripts expect each compiler log in `.dotbuild/perf/<variant>.log`.

With the optimized engine built, run the following from the repository root.

```powershell
pwsh -NoProfile -File tools/nyro/Source.ps1 -Stage Package -Optimized
pwsh -NoProfile -File tools/nyro/Verify.ps1 -Optimized
```

The standalone test launcher under `dist\local\NYRO-<BuildID>` uses its own profile. To build the installer, add `-Optimized` to the Package.ps1 command below. It uses the regular launcher and the same optimized engine. If a standard package already occupies `dist\source\package-<BuildID>`, archive it separately before packaging the optimized version. Keep older preview packages and their inventories for `VerifySessions.ps1 -Optimized -PreviousBuild <BuildID>`.

## Local installer and signing review

Use Inno Setup 7 to create an unsigned local test installer. Use a unique version and build ID for each public preview. The updater checks a separate, detached signature on the final installer.

```powershell
pwsh -NoProfile -File tools/nyro/PrepareSigning.ps1
pwsh -NoProfile -File tools/nyro/Package.ps1 -Compiler ISCC.exe
```

The installer goes to `dist\source\installers`. The second command produces local metadata and SHA-256 inventories under `dist\source\signpath`. Neither command signs, installs or uploads files. See the [code signing policy](code-signing.md), [release checklist](signing-review.md) and [privacy notice](privacy.md).

Installer registration is per Windows user. Windows manages the default browser. Users can disable the GitHub startup check during setup. Manual update checks stay available in About NYRO.

## Verification

```powershell
pwsh -File tools/nyro/Verify.ps1
pwsh -File tools/nyro/Verify.ps1 -TestWindow -TestLegacy
pwsh -File tools/nyro/VerifySessions.ps1 -PreviousBuild 20261222180000 -TestCapture
```

The first two commands create isolated builds, test profiles, screenshots and reports under `dist`. The window test briefly opens NYRO. Check native transparency and rounded corners in a visible window, since screenshots omit parts of the Windows compositor. The legacy option exercises older profile settings.

The session test needs both builds on disk. Substitute the ID of an older source build with its application inventory as needed. Add `-IncludeIntermediate` to test every available build between the two. It checks 24 synthetic cookies across restarts, same-tab navigation and a reload on a loopback server. The capture option uses a simulated camera and microphone. It checks permissions, reselects the camera by device ID and waits for video output.

## Sidebar motion

Run the offline probe against a packaged local build. Use a fresh label for each run.

```powershell
pwsh -File tools/nyro/performance/Sidebar.ps1 -Label wide -Width 1610 -Hover -Video -Refresh 165
pwsh -File tools/nyro/performance/Sidebar.ps1 -Label narrow -Width 1120 -Hover -Video -Scale 1.25 -Refresh 60
pwsh -File tools/nyro/performance/Sidebar.ps1 -Label tiles -Width 1460 -CheckTiles -Rounds 1
pwsh -File tools/nyro/performance/Sidebar.ps1 -Label fluid -Width 1120 -CheckTitle -Rounds 2
pwsh -File tools/nyro/performance/Sidebar.ps1 -Label limit -Width 1300 -CheckTitle -Rounds 2
```

`-Hover` drives the edge and leave timers on both sides. `-Video` plays a silent local test pattern over a responsive grid. The probe checks the layout buffer in both directions, video frame callbacks, final alignment, the stationary edge, rapid reversals, tab switches and scroll repaints. It writes timing samples to `.dotbuild/perf/results/<label>-sidebar.json`. Use `-Windowed` to exercise the Windows compositor.

`-CheckTiles` opens an isolated offline window and uses Windows Graphics Capture. Keep the window visible and at its initial size. The test delays each page resize by 65 ms and checks two lines on a scrollable surface. They must stay visible and move at most one physical pixel vertically. The helper is built with the local Windows toolchain. It reads a single column of the test window and writes timestamps and line positions to `tiles.csv` in the test directory. Its deliberate delays make this run unsuitable for timing comparisons.

`-CheckTitle` uses the same capture helper, a fixed header line and a moving line below a live 16:9 player. The helper also reads a single row to measure the page width in the same frame. At 1120 pixels the video fills the width. At 1300 pixels it reaches a height limit during the slide. The first round delays layout by 33 ms. The second uses 115 ms to simulate a busy page. Missing markers, title drift and backward jumps fail the test. A large step of the entire page produces a warning. The JSON report includes travel, the largest step, the largest backward movement and the maximum error relative to the visible page width in physical pixels.

For a visual check, watch a playing video with the sidebar on each side. Check a wide theater view, a narrow window where the video fills the width, and a two-column player. Inspect the video edges during motion. Layout measurements alone can miss an out-of-date frame on screen.

## Memory measurements

```powershell
pwsh -File tools/nyro/Measure.ps1 -Seconds 12
pwsh -File tools/nyro/MeasurePreview.ps1 -Offline
pwsh -File tools/nyro/MeasurePreview.ps1 -Offline -Startup -TestWindow
pwsh -File tools/nyro/MeasurePreview.ps1 -Offline -Settle
```

`Measure.ps1` samples CPU and private memory for running browsers. `MeasurePreview.ps1` runs a separate copy. Its HTTP counters include failed attempts and omit early startup and traffic outside the observed channels. The test copy blocks recognized telemetry requests. Omit `-Offline` to allow network activity. `-Settle` adds a 35-second wait before a second sample.

The following results are historical, from fresh offline profiles with one tab and no personal extensions. Process values are medians of five samples. Gecko's image reports can include shared surfaces, so do not add them to process totals.

| Headless test | 20261221190008 | 20261221190010 |
| --- | ---: | ---: |
| Processes during local video | 7 | 5 |
| Total idle memory | 569.5 MiB | 522.3 MiB |
| Total during local video | 547.5 MiB | 503.7 MiB |
| Video content process | 30.9 MiB | 30.9 MiB |
| Child image memory after 96 full HD images | 765.1 MiB | 385.4 MiB |

Two fewer background processes account for most of the video difference. These figures cannot predict memory use on YouTube.

| Offline test | 20261221190011 | 20261221190012 |
| --- | ---: | ---: |
| Empty Windows window, run 1 | 604.0 MiB | 575.3 MiB |
| Empty Windows window, run 2 | 611.9 MiB | 577.8 MiB |
| Headless local video | 500.5 MiB | 507.5 MiB |
| Image memory immediately after decoding | 385.4 MiB | 385.4 MiB |
| Image memory after about 54 seconds idle | 385.4 MiB | 13.5 MiB |

Window measurements began about 40 seconds after launch, before manual memory cleanup. The image test keeps 96 images in the document with one visible, then checks pixels and continued playback. The startup cleanup skipped active video.

## Source and credits

The changes use the [Mozilla Public License 2.0](../LICENSE). The application keeps internal Zen identifiers for compatibility. NYRO modules live in [src/nyro](../src/nyro) and the settings window in [src/zen/settings](../src/zen/settings). Archived [Zen workflows](../.github/zen-workflows) are kept outside the active GitHub Actions directory.

The new tab artwork is by [Martin Martz](https://unsplash.com/photos/a-blue-and-purple-background-with-wavy-shapes-1hg6NpO0kIk). Audio Indicator Enhanced by Kaedriz inspired the playback indicator. The NYRO icon comes from the project's original artwork.

# Windows preview

NYRO packages the Windows x64 runtime from [Zen Desktop 1.27.1b](https://github.com/zen-browser/desktop/tree/74e8945911ee5bbbda32d31e25c6ca128751d024) with Gecko 162.0.1. The installer includes the runtime. Updating a separate Zen installation leaves NYRO unchanged.

## Install and update

Download the Windows x64 setup from [GitHub Releases](https://github.com/NYRO-LAB/NYRO/releases). Setup installs under `%LOCALAPPDATA%\Programs\NYRO` for the current Windows user. It registers a Start menu entry and handlers for HTTP, HTTPS, HTM and HTML. Windows manages the default browser. Close all NYRO windows before installing or updating.

Installed builds check GitHub once when the first regular window starts. You can also use **About NYRO → Check for updates**. Each check requests the latest 30 releases from GitHub without signing in. GitHub receives the connection's IP address. NYRO accepts published `vX.Y.Za` tags with a matching Windows x64 installer and signature.

Choose **Download** in About NYRO to start the transfer. Reopen the window to see progress or cancel. After signature verification, **Restart** closes NYRO, runs Setup silently for the current Windows user and opens the updated browser. The helper verifies the file again before installation. If another profile is running, close it before restarting. Versions through 0.1.2a still open the interactive installer. The executables lack a Windows Authenticode certificate, so Windows may prompt about the publisher.

## Build and run

Install PowerShell 7, Node.js 24 and MinGW with `gcc` and `windres`. The build expects the pinned Zen version at `C:\Program Files\Zen Browser`. Run this from the repository root.

```powershell
pwsh -File tools/nyro/Build.ps1
```

The build checks the source hashes and host signature, then creates a local runtime of roughly 320 MiB. Close all windows from previous previews and start **`dist\NYRO\NYRO.exe`**. The executable inside `engine` needs the launcher's application arguments. Use `--profiles` on the outer launcher to open **Profiles & Import**.

Existing previews keep their profile directory under `%APPDATA%\Foxxz`. Zen has a separate profile directory. See the [import guide](../FEATURES.md#profiles-and-import) before moving data.

## Package a release

Install Inno Setup 7 or supply the path to `ISCC.exe`. The package step selects one application build, its launcher, license and engine. The updater uses the .NET Framework compiler included with Windows.

```powershell
pwsh -File tools/nyro/Package.ps1 -Compiler ISCC.exe
```

Only the maintainer can add `-Sign` with the matching Windows user key. The release key is separate from GitHub credentials. Back it up securely before changing computers. The repository contains just the public key. An independent fork needs its own release key and repository endpoints.

Publish the resulting setup, its `.sig` and `.sha256` files from `dist\releases` together. The signature covers the project, installer filename and SHA-256 digest. The updater's `--verify-release` option downloads and verifies the current release without starting it.

## Verification

```powershell
pwsh -File tools/nyro/Verify.ps1
pwsh -File tools/nyro/Verify.ps1 -TestWindow -TestLegacy
pwsh -File tools/nyro/VerifySessions.ps1 -PreviousBuild 20261221190020 -TestCapture
```

The first two commands create isolated builds, test profiles, screenshots and reports under `dist`. The window test briefly opens NYRO. Check native transparency and rounded corners in a visible window, since screenshots omit parts of the Windows compositor. The legacy option exercises older profile settings.

The session test needs both builds on disk. Substitute the ID of an older installed preview as needed. Add `-IncludeIntermediate` to test every available build between the two. It checks 24 synthetic cookies across restarts, same-tab navigation and a reload on a loopback server. The capture option uses a simulated camera and microphone. It checks permissions, reselects the camera by device ID and waits for video output.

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

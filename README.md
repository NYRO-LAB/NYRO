<!--
   - This Source Code Form is subject to the terms of the Mozilla Public
   - License, v. 2.0. If a copy of the MPL was not distributed with this
   - file, You can obtain one at http://mozilla.org/MPL/2.0/.
   -->

# NYRO

![NYRO in dark mode with the address bar above the new tab page](docs/assets/nyro-home.png)

NYRO is a lightweight Windows browser based on [Zen](https://github.com/zen-browser/desktop/tree/74e8945911ee5bbbda32d31e25c6ca128751d024) and [Firefox](https://www.firefox.com/). I built it mainly for myself and a few friends.

[Download NYRO 0.2.2a for Windows x64](https://github.com/NYRO-LAB/NYRO/releases/download/v0.2.2a/NYRO-Setup-0.2.2a-win64.exe)

This is an early preview. With automatic checks enabled, NYRO checks GitHub at startup and when you open **Settings**. You can also check manually in **About NYRO**. Downloads start on request. NYRO verifies updates with its own signature. Windows may show an unknown publisher warning for the installer.

[Releases](https://github.com/NYRO-LAB/NYRO/releases) · [Report a bug](https://github.com/NYRO-LAB/NYRO/issues/new/choose) · [Privacy](docs/privacy.md) · [License](LICENSE)

To build on Windows x64, install PowerShell 7, Git, 7-Zip, rustup and MinGW-w64. Run `pwsh -File tools/nyro/Source.ps1` from a fresh checkout in a short path without spaces.

[Wallpaper by Martin Martz](https://unsplash.com/photos/a-blue-and-purple-background-with-wavy-shapes-1hg6NpO0kIk) · Audio indicator inspired by Kaedriz’s Audio Indicator Enhanced · Dislike estimates by [Return YouTube Dislike](https://www.returnyoutubedislike.com/)

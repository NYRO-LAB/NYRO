# Code signing policy

NYRO has no public Windows code signing certificate. This policy describes the proposed Windows release process. The project has not been accepted by the SignPath Foundation.

[NYRO-LAB](https://github.com/NYRO-LAB) maintains the project and authors the Windows build. Release reviewers and signing approvers have not yet been assigned. Production signing stays disabled until these roles are assigned, all maintainers use multi-factor authentication on GitHub and SignPath, and the project has approval from the signing provider.

## Source and review

NYRO uses [Zen Desktop 1.27.1b](https://github.com/zen-browser/desktop/tree/74e8945911ee5bbbda32d31e25c6ca128751d024) and [Firefox 162.0.1](https://archive.mozilla.org/pub/firefox/releases/162.0.1/source/). A reviewer must check upstream changes, patches, dependencies, packaging scripts and workflow changes before a release. Every outside contribution needs maintainer review. Each signing request requires explicit approval for the reviewed revision and the intended artifacts.

## Windows builds

Build the Windows application from a clean checkout of the reviewed release revision on an approved hosted runner. Sign only the NYRO launcher and update utility. The modified Gecko executable requires separate approval of the fork and its origin. Never sign third-party binaries under the project's identity.

Verify the returned signatures, package the verified files, then request a separate signature for the installer. Generate NYRO's detached update signature and checksum over the final installer bytes. The browser uses that separate signature to authenticate updates.

Keep any build with an unresolved security detection out of distribution until investigated. Report issues without sharing private data through [GitHub](https://github.com/NYRO-LAB/NYRO/issues).

[Privacy](privacy.md) · [Windows build](windows-preview.md) · [SignPath Foundation requirements](https://signpath.org/terms)

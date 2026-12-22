# Windows release review

This is a local preparation checklist. No workflow, signing account, certificate or production approval is configured.

## Before applying

- Resolve the Defender report against the old package. Document the outcome and investigate any further findings. Rebuilding does not settle a malware report.
- Review every component and redistribution license, including artwork, bundled extensions, third-party libraries and the installer. Check eligibility under the [Foundation terms](https://signpath.org/terms).
- Make the upstream fork and its reviewed release ancestry verifiable. The current NYRO repository contains an imported source snapshot. It does not show Zen ancestry on the NYRO release branch. Establish the visible fork relationship and confirm the upstream releases are normally signed. Obtain a decision on the modified engine before requesting its signature.
- Confirm active maintenance, published releases, project reputation and ownership. Name the reviewers and signing approvers in the [code signing policy](code-signing.md). Require MFA on both services and protect release changes and approval environments.
- Verify the privacy notice against actual network traffic, including inherited Firefox services, and test the installer choices on a clean Windows account. Link the policy from the home and release pages. Only after acceptance add the exact provider credit and links required by the Foundation.
- [Apply](https://signpath.org/apply) only with the maintainer's explicit approval. Allocate a new version and build ID before any new release.

## Local checks

```powershell
node --test tools/nyro/tests.mjs
pwsh -File tools/nyro/TestSource.ps1 -Compiler ISCC.exe
pwsh -File tools/nyro/PrepareSigning.ps1 -Stage Plan
```

The test uses temporary fixtures and compiles the helper programs. Inno Setup runs with output disabled. Plan generates three [artifact configurations](https://docs.signpath.io/artifact-configuration/examples) in `dist/source/signpath/<build-id>`. Each ZIP has an explicit path list, product name and product version. Regenerate and review them when the version changes.

- Application.xml covers the launcher and updater.
- Engine.xml is a separate proposal for the modified, source-built browser executable. Keep it disabled pending fork approval.
- Installer.xml covers the final Inno Setup executable.

After a complete build, Package.ps1 creates unsigned test files and JSON inventories with hashes. The local base commit plus a dirty flag documents development state. These files do not establish trusted build origin. Keep the test installer local.

## Hosted release design

1. Follow the [GitHub connector requirements](https://docs.signpath.io/trusted-build-systems/github). Every job leading to a signing request must use a GitHub-hosted runner. Measure the required disk space and compare it with [runner capacity](https://docs.github.com/en/actions/reference/runners/github-hosted-runners) before enabling a build. Get spending approval before using a larger runner.
2. Use a protected revision and pin all actions by full commit. Build from a clean checkout, review source pins, run the checks above and the isolated browser tests. Reject dirty or mismatched sources. Never accept uploaded local build inputs. Keep signing credentials out of build jobs.
3. Stage only the exact paths in each approved XML, preserving relative paths. Upload each group individually via actions/upload-artifact. In a separate protected job pass its immutable artifact ID, organization ID, project slug, configuration slug and policy slug to signpath/github-action-submit-signing-request. Use a scoped API token stored as an environment secret. Require manual approval for every request.
4. Verify the approved publisher, timestamp, chain and file identity of returned files. Refresh engine/NYRO.sha256 from the approved engine. Compile the installer from that verified staging directory without rebuilding any signed file. The local Package.ps1 deliberately rebuilds unsigned inputs and must not be used for this final step.
5. Sign the installer separately. Verify its publisher and test install, upgrade, startup checks, profile isolation, uninstall and rollback in an isolated Windows environment. Only then use Signing.ps1 and TestUpdate.ps1 on the final bytes with the maintainer's existing update key. Publish the exact verified installer, detached signature and checksum together after explicit authorization.

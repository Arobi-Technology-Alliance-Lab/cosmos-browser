<p align="center">
  <a href="https://aura-genesis.org/cosmos"><img src="https://aura-genesis.org/og/cosmos.svg" alt="Cosmos Browser by Arobi" width="760"></a>
</p>

# Cosmos Browser (1 Cm)

**A private, fast browser by Arobi.** Trackers blocked before they load. Your Chrome extensions still work. Every
update signed and checked.

- **Download for Windows (x64, 0.3.6):** [Cosmos_0.3.6_x64-setup.exe](https://github.com/Arobi-Technology-Alliance-Lab/cosmos-browser/releases/download/v0.3.6/Cosmos_0.3.6_x64-setup.exe)
  (see the [v0.3.6 release](https://github.com/Arobi-Technology-Alliance-Lab/cosmos-browser/releases/tag/v0.3.6) and the [demo video](https://github.com/Arobi-Technology-Alliance-Lab/cosmos-browser/releases/download/v0.3.4/cosmos-gno-demo.mp4), recorded on 0.3.4)
- **Product page:** https://aura-genesis.org/cosmos
- **Also in your Ullumii workspace:** Cosmos runs inside Ullumii Cloud with its own Privacy Shield, for research.

## What it does

- **Privacy Shield, on before your first page.** Trackers are blocked before they load.
- **Your Chrome extensions still work.**
- **Dangerous addresses never load.** Local files, scripts, cloud-metadata and private-network addresses are refused
  when a page tries to send you there. A sign-in that returns to an app on your computer asks you first.
- **Pages stay in their lane.** Websites run apart from the browser itself and cannot reach its controls. If an AI
  agent wants to click or type for you, you approve each action once, and Cosmos keeps a record.
- **Every update is signed by Arobi and checked in the app before it installs.**

## Install

Windows 10 or 11, x64. The installer is per-user: no administrator rights needed.

1. Download `Cosmos_0.3.6_x64-setup.exe` from the link above or from this repository's release.
2. Check it (optional but recommended): its SHA-256 is
   `5abcd5a0f8b84a328dcbd2d3625aed2632ac789642419af5f82d4a38dd4ade0c`.
   In PowerShell: `Get-FileHash .\Cosmos_0.3.6_x64-setup.exe -Algorithm SHA256`.
   The same hash is recorded on gno.land mainnet: [verify it there](https://gno.land/r/g1jkstuy23a8e44jvdjajc5gjjry9vwevmkvmdak/cosmos/v3:verify/0.3.6/windows-x64/5abcd5a0f8b84a328dcbd2d3625aed2632ac789642419af5f82d4a38dd4ade0c).
3. Run it.

**About the Windows notice.** Updates are signed with Arobi's key and checked in the app. Windows Authenticode
code-signing for the installer is not in place yet, so Windows SmartScreen may ask you to confirm the first run.

## Verify a release

Each release ships with:

- `SHA256SUMS`: the SHA-256 of every file in the release.
- `manifest-stable.json`: a signed release manifest (DSSE v1, Ed25519). Its payload names the version, the file,
  its size and its SHA-256; its signature is by the key `cosmos-browser:1bdc6d20171ba490`. The same manifest is served
  at https://downloads.aura-genesis.org/cosmos-browser/latest.json, and Cosmos checks it before any update.

## Release record on gno.land

Cosmos records each release in a gno.land realm, `r/arobi/cosmos` (source in [gno.land/r/arobi/cosmos](gno.land/r/arobi/cosmos)):
its version, platform, size, SHA-256 and the fingerprint of the key that signs the update feed. A recorded hash can
never be changed; a bad release can only be revoked, with a reason. Its `verify/<version>/<platform>/<sha256>` page, or
`Verify(version, platform, sha256)`, answers `VERIFIED` only for the published installer. The realm holds no money. It
is part of Cosmos's [Gnome Tavern submission](HACKATHON_SUBMISSION.md).

## What's new in 0.3.6

- **Wallets from the first start.** Adena and the Arobi Wallet show in the toolbar the first time you start Cosmos.
  Adena opens its setup in a tab, as it does in Chrome, and the Arobi Wallet opens beside the page and stays open.
- **0.3.6 recorded on gno.land mainnet** (`gnoland-1`) at block `2,313,551`, in
  [`r/g1jkstuy23a8e44jvdjajc5gjjry9vwevmkvmdak/cosmos/v3`](https://gno.land/r/g1jkstuy23a8e44jvdjajc5gjjry9vwevmkvmdak/cosmos/v3), and on `onyx-1` at block `1,888,004`.

Earlier: 0.3.5 made wallet side panels open and stay open, capped sign-in popups at three, and was the first release
recorded on mainnet (block `2,304,285`); 0.3.4 added DevTools inside the window and fixed two-factor and QR sign-ins
(Adena popups, GitHub and X); 0.3.2 brought the Arobi Wallet and Adena on first start, CRX3 verification and
per-extension icons.

## Security testing

Cosmos is tested with **Crucible**, Arobi's security campaign tool. On 2026-12-09 its campaign on 0.3.1 (the real
executable, the signed update feed, the download store and the hosted Cosmos service) passed **15 of 15 checks**,
none critical or high failing ([CRUCIBLE-0.3.1.md](CRUCIBLE-0.3.1.md)). On 2026-12-10 the campaign on 0.3.2 passed
13 of 15: the two runtime checks could not start their own Cosmos window because Cosmos was already open on the test
computer, and the code they test is unchanged since 0.3.1 ([CRUCIBLE-0.3.2.md](CRUCIBLE-0.3.2.md)). More:
https://aura-genesis.org/proof/crucible.

## Licence

Cosmos Browser is proprietary software: free to download and use under the
[Arobi Proprietary License](https://aura-genesis.org/cosmos/license) (also in [LICENSE](LICENSE)). It is not
open-source; this repository hosts releases and documentation, not the source code.

(c) 2026 Arobi Technology Alliance, Inc. All rights reserved.

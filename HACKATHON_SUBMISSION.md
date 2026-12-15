# Gnome Tavern submission: Cosmos Browser (1 Cm)

*A private, fast desktop browser by Arobi with the Adena gno.land wallet built in, and an on-chain release registry
on gno.land so anyone can check a download without trusting a web page.*

Cosmos itself is proprietary, closed-source software (see [LICENSE](LICENSE)); its source is not published and is not
part of this submission. What is public here: the signed installers, the security test reports, and the gno.land realm
below, whose source is also public on-chain.

## What we built for Gnome Tavern

1. **Adena comes with Cosmos (0.3.6).** The Adena wallet and the Arobi Wallet show in the toolbar on a profile's
   first start. Adena is installed from the Chrome Web Store, and Cosmos checks the CRX3 package before it installs.
   In 0.3.6 Adena opens its setup in a tab, as it does in Chrome, and the Arobi Wallet opens beside the page and stays
   open; since 0.3.5 an extension built for Chrome's side panel opens its side panel page in Cosmos. Cosmos also has DevTools in the browser window, two-factor and
   QR sign-ins that work (Adena popups, GitHub and X), and automatic updates checked against DSSE Ed25519 manifests.
   gno.land dApps open and sign in Cosmos without the user installing anything else.
2. **`r/arobi/cosmos`, a release registry on gno.land** ([source](gno.land/r/arobi/cosmos), tests included):
   - The operator records each release once: version, platform, installer size, SHA-256, HTTPS download address, and
     the fingerprint of the key that signs the update feed.
   - A published hash can never be changed. A bad release is revoked with a reason, and a fixed one gets a new version.
   - Anyone can check a download: `Verify(version, platform, sha256)` returns `VERIFIED`, `MISMATCH`, `REVOKED` or
     `UNKNOWN`, and gnoweb serves the same verdict at `verify/<version>/<platform>/<sha256>`.
   - A curated shelf of gno.land dApps that work in Cosmos, including Arobi Whisper and the Immaculate SDK Agent
     Builder.
   - The realm holds no money: no payable function and no payout address. Caller text in the rendered page is escaped,
     so it cannot open links, images or HTML. Only a direct user call from the operator can write.

## Try it

- **Download Cosmos for Windows x64 (0.3.6):** [Cosmos_0.3.6_x64-setup.exe](https://github.com/Arobi-Technology-Alliance-Lab/cosmos-browser/releases/download/v0.3.6/Cosmos_0.3.6_x64-setup.exe)
  (4,063,972 bytes, SHA-256 `5abcd5a0f8b84a328dcbd2d3625aed2632ac789642419af5f82d4a38dd4ade0c`, also on [downloads.aura-genesis.org](https://downloads.aura-genesis.org/cosmos-browser/0.3.6/Cosmos_0.3.6_x64-setup.exe); both
  copies were downloaded and hashed on 2026-12-15, and both match).
  See the [v0.3.6 release](https://github.com/Arobi-Technology-Alliance-Lab/cosmos-browser/releases/tag/v0.3.6).
  Windows Authenticode signing is not bought yet, so SmartScreen may ask once; every update is signed by Arobi and
  checked in the app before it installs.
- **Check it on gno.land mainnet:** compute the file's SHA-256 (`certutil -hashfile Cosmos_0.3.6_x64-setup.exe SHA256`) and open
  the realm's [verify/0.3.6/windows-x64/... page](https://gno.land/r/g1jkstuy23a8e44jvdjajc5gjjry9vwevmkvmdak/cosmos/v3:verify/0.3.6/windows-x64/5abcd5a0f8b84a328dcbd2d3625aed2632ac789642419af5f82d4a38dd4ade0c) (`VERIFIED`; any other hash answers `MISMATCH`).
- **Watch the recorded demo:** [cosmos-gno-demo.mp4](https://github.com/Arobi-Technology-Alliance-Lab/cosmos-browser/releases/download/v0.3.4/cosmos-gno-demo.mp4) (recorded on 0.3.4: Cosmos Browser verifying its own release hash against `r/arobi/cosmos` on `onyx-1` and launching the curated dApps).
- **Product page:** https://aura-genesis.org/cosmos

## On-chain

| Network | Realm | Status |
| --- | --- | --- |
| Onyx testnet (`onyx-1`) | `gno.land/r/g1jkstuy23a8e44jvdjajc5gjjry9vwevmkvmdak/cosmos/v3` | live (published `0.3.2` at block `1,793,198` on 2026-12-11; `0.3.4` at block `1,811,602`, tx `rOZVFGbePAlEZOoy9PoMUaJh6lzbq3ldnr3PcBsFiK4=`, on 2026-12-12; `0.3.5` at block `1,878,162`, tx `10IxCp3IK7rt5vPwmV/pWCoMxJHkqHKxaEyXDacNZ64=`, and `0.3.6` at block `1,888,004`, tx `PPAPihnCwcCeIF7Pi6SdR5kn8+G0vhQQOhlyWebOsfA=`, both on 2026-12-15): [gnoweb](https://onyx.testnets.gno.land/r/g1jkstuy23a8e44jvdjajc5gjjry9vwevmkvmdak/cosmos/v3), [verify 0.3.6](https://onyx.testnets.gno.land/r/g1jkstuy23a8e44jvdjajc5gjjry9vwevmkvmdak/cosmos/v3:verify/0.3.6/windows-x64/5abcd5a0f8b84a328dcbd2d3625aed2632ac789642419af5f82d4a38dd4ade0c) |
| Mainnet (`gnoland-1`) | `gno.land/r/g1jkstuy23a8e44jvdjajc5gjjry9vwevmkvmdak/cosmos/v3` | **live**: deployed from the same key on 2026-12-15 at block `2,297,571` (tx `8TY6ejAZDW+89thhWBSKNV517soLLthgf6hozBB/W5k=`; a first submission at block `2,295,331` declared too small a storage deposit and was replaced), passed gno.land's package review (GPAS) the same day, and holds Cosmos `0.3.5`, published at block `2,304,285` (tx `mUMSYGJjHRbth4JDvsNwBWVVR4i6IXVlgkVxO6MvCR4=`), and `0.3.6`, published at block `2,313,551` (tx `N9HKoG52S91kEZpn6EziQruv5wtH0Tdo99i1fhQIsSM=`): [gnoweb](https://gno.land/r/g1jkstuy23a8e44jvdjajc5gjjry9vwevmkvmdak/cosmos/v3), [all releases](https://gno.land/r/g1jkstuy23a8e44jvdjajc5gjjry9vwevmkvmdak/cosmos/v3:releases), [verify 0.3.6](https://gno.land/r/g1jkstuy23a8e44jvdjajc5gjjry9vwevmkvmdak/cosmos/v3:verify/0.3.6/windows-x64/5abcd5a0f8b84a328dcbd2d3625aed2632ac789642419af5f82d4a38dd4ade0c) |

## Run the tests

The realm's tests run with `gno test` (Gno v1.8.0 or current master). They cover publish, verify and revoke, the
immutability of a published hash, operator-only writes, input validation (versions, platforms, hashes, HTTPS
addresses, signer fingerprints), the dApp shelf, operator transfer, and escaping in the rendered page.

```bash
cd gno.land/r/arobi/cosmos
gno test -v .
```

## Judging notes

- **Technical quality:** small, single-purpose realm. Immutable records, explicit verdicts, validated input, escaped
  output, no funds held. Every rule has a test.
- **User appeal:** a browser people can install today, with the gno.land wallet ready on first start, and a one-step
  way to prove the installer is the real one.
- **Creativity:** gno.land as a public, tamper-evident release ledger for desktop software, next to the signed update
  feed the app already checks.
- **Docs and demo:** this file, the realm's README section, the public Crucible reports
  ([0.3.1](CRUCIBLE-0.3.1.md), [0.3.2](CRUCIBLE-0.3.2.md)), and the live recorded demo ([cosmos-gno-demo.mp4](https://github.com/Arobi-Technology-Alliance-Lab/cosmos-browser/releases/download/v0.3.4/cosmos-gno-demo.mp4)).

Copyright (c) 2026 Arobi Technology Alliance, Inc. Cosmos Browser is proprietary software under the Arobi Proprietary
License; the realm in `gno.land/r/arobi/cosmos` is published on-chain for anyone to read and verify.

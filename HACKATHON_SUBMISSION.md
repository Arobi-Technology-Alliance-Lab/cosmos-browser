# Gnome Tavern submission: Cosmos Browser (1 Cm)

*A private, fast desktop browser by Arobi with the Adena gno.land wallet built in, and an on-chain release registry
on gno.land so anyone can check a download without trusting a web page.*

Cosmos itself is proprietary, closed-source software (see [LICENSE](LICENSE)); its source is not published and is not
part of this submission. What is public here: the signed installers, the security test reports, and the gno.land realm
below, whose source is also public on-chain.

## What we built for Gnome Tavern

1. **Adena comes with Cosmos (0.3.2).** The Adena wallet and the Arobi Wallet are ready on a profile's first start.
   Adena is installed from the Chrome Web Store, and Cosmos checks the CRX3 package before it installs. gno.land dApps
   open and sign in Cosmos without the user installing anything else.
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

- **Download Cosmos for Windows x64:** [Cosmos_0.3.2_x64-setup.exe](https://downloads.aura-genesis.org/cosmos-browser/0.3.2/Cosmos_0.3.2_x64-setup.exe)
  (3,967,849 bytes, SHA-256 `19aca8aeb21f5c66a8c13bd77386bc18bc93dfb7f2ca5fbf54c437414fa3e07d`). It is also on this
  repository's [releases](https://github.com/Arobi-Technology-Alliance-Lab/cosmos-browser/releases/tag/v0.3.2).
  Windows Authenticode signing is not bought yet, so SmartScreen may ask once; every update is signed by Arobi and
  checked in the app before it installs.
- **Check it on gno.land:** compute the file's SHA-256 (`certutil -hashfile Cosmos_0.3.2_x64-setup.exe SHA256`) and open
  the realm's `verify/0.3.2/windows-x64/<sha256>` page (link below once deployed).
- **Product page:** https://aura-genesis.org/cosmos

## On-chain

| Network | Realm | Status |
| --- | --- | --- |
| Onyx testnet (`onyx-1`) | `gno.land/r/g1jkstuy23a8e44jvdjajc5gjjry9vwevmkvmdak/cosmos/v3` | live since 2026-12-11 (block 1,793,198): [gnoweb](https://onyx.testnets.gno.land/r/g1jkstuy23a8e44jvdjajc5gjjry9vwevmkvmdak/cosmos/v3), [verify 0.3.2](https://onyx.testnets.gno.land/r/g1jkstuy23a8e44jvdjajc5gjjry9vwevmkvmdak/cosmos/v3:verify/0.3.2/windows-x64/19aca8aeb21f5c66a8c13bd77386bc18bc93dfb7f2ca5fbf54c437414fa3e07d) |
| Mainnet (`gnoland-1`) | the same path on mainnet | after the onyx check, from the same deployer key |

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
  ([0.3.1](CRUCIBLE-0.3.1.md), [0.3.2](CRUCIBLE-0.3.2.md)) and the demo video (to be added).

Copyright (c) 2026 Arobi Technology Alliance, Inc. Cosmos Browser is proprietary software under the Arobi Proprietary
License; the realm in `gno.land/r/arobi/cosmos` is published on-chain for anyone to read and verify.

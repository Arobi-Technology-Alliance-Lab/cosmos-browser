Crucible is Arobi's security campaign tool. This is the verdict of its campaign on Cosmos Browser 0.3.2: the source of
the release, the signed update feed, the download store, the hosted Cosmos service and the Windows executable of 0.3.2.
Each check is chained to the one before it by SHA-256; the chain head below commits to the whole list.

# Crucible campaign verdict: Cosmos Browser 0.3.2 (2026-12-10)

- **Verdict:** **FAIL** (13 of 15 passed; the two that did not are explained below)
- **Mode:** `static+crypto+live+runtime`
- **Completed At (UTC):** `2026-12-10T16:15:31.131Z`
- **Checks Passed:** 13/15 (Critical: 2, High: 0)
- **Tamper-Evident Chain Head (SHA-256):** `edcb2145db8600a27895c375756a12c9f18a61a06c9d34303bbdd4fa5ad1387e`

| ID | Suite | Severity | Status | Check |
|---|---|---|---|---|
| `CRUCIBLE-COSMOS-000` | standalone-source | CRITICAL | **PASS** | The source read is one exact commit: a git checkout with no changes |
| `CRUCIBLE-COSMOS-001` | standalone-ssrf | CRITICAL | **PASS** | IPv6-mapped IPv4, NAT64, 6to4, Teredo, metadata & userinfo SSRF blocking |
| `CRUCIBLE-COSMOS-002` | standalone-ssrf | HIGH | **PASS** | Remote-to-loopback cross-origin redirect blocking |
| `CRUCIBLE-COSMOS-012` | standalone-runtime-config | CRITICAL | **PASS** | One WebView2 environment: the panes use exactly the main window switches (tauri.conf.json, exported by build.rs) |
| `CRUCIBLE-COSMOS-003` | standalone-privacy | HIGH | **PASS** | Out-of-the-box Privacy Shield enabled by default (trackers, param-strip, HTTPS-First, GPC/DNT, WebRTC IP, permissions, private search) |
| `CRUCIBLE-COSMOS-004` | standalone-updater | CRITICAL | **PASS** | DSSE v1 Ed25519 pinned live updater parity & anti-rollback enforcement |
| `CRUCIBLE-COSMOS-005` | standalone-isolation | CRITICAL | **PASS** | Main-window-only Tauri IPC ACL isolation & Explorer arg injection guard |
| `CRUCIBLE-COSMOS-006` | standalone-license | MEDIUM | **PASS** | Arobi Proprietary License bundled in LICENSE, NSIS MUI_PAGE_LICENSE & installed LICENSE.txt |
| `CRUCIBLE-COSMOS-007` | r2-release-integrity | CRITICAL | **PASS** | DSSE v1 Ed25519 manifest signature and SHA256SUMS verification |
| `CRUCIBLE-COSMOS-008` | cloud-security | CRITICAL | **PASS** | Cloud Cosmos Worker constant-time auth, single-target pinning, IPv6/NAT64/6to4/Teredo/metadata blocks |
| `CRUCIBLE-COSMOS-009` | cloud-privacy | HIGH | **PASS** | Cloud Cosmos Worker out-of-the-box Privacy Shield (Sec-GPC: 1, DNT: 1, tracker URL blocking) |
| `CRUCIBLE-COSMOS-010` | live-cloud-probe | CRITICAL | **PASS** | Live Cloud Cosmos Browser /health 200 (booleans only) & unauthenticated /v1/sessions 401 fail-closed |
| `CRUCIBLE-COSMOS-011` | live-r2-kluster | CRITICAL | **PASS** | Live R2 Kluster downloads.aura-genesis.org/cosmos-browser/latest.json (DSSE verified) + installer HEAD integrity |
| `CRUCIBLE-COSMOS-013` | standalone-runtime | CRITICAL | **FAIL** | The real executable opens a public site in the governed pane (throwaway WebView2 profile) |
| `CRUCIBLE-COSMOS-014` | standalone-runtime | CRITICAL | **FAIL** | The real executable refuses a cloud-metadata address and a file:// URL before any page loads (no pane) |

## Why CRUCIBLE-COSMOS-013 and -014 did not pass

Both start the real Cosmos executable and watch what it does. On the test computer a copy of Cosmos was already open.
Cosmos runs one instance per person: a second start hands its address to the running window and exits. So each test
start exited after 624 ms with code 0 and never opened its own window, and both checks recorded "no pane, no window".
They measured the computer, not the release.

What they test has not changed since 0.3.1: `browser.rs`, `browser_policy.rs` and `privacy_shield.rs` are
byte-identical between the 0.3.1 and 0.3.2 sources. 0.3.2 changed only the bundled extensions
(`default_extensions.rs`, `extensions.rs`), the first-run step that installs them (`main.rs`), one permission for that
step and the version. Cosmos 0.3.1 passed both checks with its real executable on 2026-12-09:

- CRUCIBLE-COSMOS-013: example.com opened in the governed pane (1280x680, 35 distinct colours);
- CRUCIBLE-COSMOS-014: the cloud-metadata address and a `file://` URL were refused before any page loaded.

Both checks run again on a computer with no Cosmos open, and this file will show that result.

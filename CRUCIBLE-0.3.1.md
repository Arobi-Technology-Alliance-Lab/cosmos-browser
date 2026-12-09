Crucible is Arobi's security campaign tool. This is the verdict of its campaign on Cosmos Browser 0.3.1: the
Windows executable of 0.3.1 run for real, the signed update feed, the download store and the hosted Cosmos service.
Each check is chained to the one before it by SHA-256; the chain head below commits to the whole list.

# Crucible campaign verdict: Cosmos Browser 0.3.1 (2026-12-09)

- **Verdict:** **PASS**
- **Mode:** `static+crypto+live+runtime`
- **Completed At (UTC):** `2026-12-09T11:21:11.828Z`
- **Checks Passed:** 15/15 (Critical: 0, High: 0)
- **Tamper-Evident Chain Head (SHA-256):** `c8e703fae186e23570f6e879ec077d9e8f5ddcde18c27875b5ff45eee4603f3f`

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
| `CRUCIBLE-COSMOS-011` | live-r2-kluster | CRITICAL | **PASS** | Live download store downloads.aura-genesis.org/cosmos-browser/latest.json (DSSE verified) + installer HEAD integrity |
| `CRUCIBLE-COSMOS-013` | standalone-runtime | CRITICAL | **PASS** | The real executable opens a public site in the governed pane (throwaway WebView2 profile) |
| `CRUCIBLE-COSMOS-014` | standalone-runtime | CRITICAL | **PASS** | The real executable refuses a cloud-metadata address and a file:// URL before any page loads (no pane) |

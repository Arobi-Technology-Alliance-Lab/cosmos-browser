#!/usr/bin/env bash
# Deploy the Cosmos release registry realm (gno.land/r/arobi/cosmos) to a gno.land chain, then optionally publish the
# current release and the dApp shelf into it. The realm holds no money: it has no payable function and no payout address.
#
# Usage:
#   GNOKEY_BIN=gnokey bash scripts/deploy-gno.sh <key-name> [namespace]
# Environment:
#   GNO_REMOTE     default https://rpc.onyx.testnets.gno.land:443 (mainnet: https://rpc.gno.land:443)
#   GNO_CHAIN_ID   default onyx-1 (mainnet: gnoland-1)
#   GNO_PKG_VERSION  default v1 (a gno package path is immutable; use v2 for any later change)
#   GNO_GAS_FEE / GNO_GAS_WANTED / GNO_MAX_DEPOSIT  defaults 50000ugnot / 30000000 / 5000000ugnot. The realm cost about
#                  0.05 GNOT in fees and a 0.36 GNOT storage deposit on onyx-1 (2026-12-11). Keep the max deposit
#                  below the key's balance.
# After a deploy, wait until the realm renders (gnoweb can lag a block or two) before calling it. On 2026-12-11, onyx-1
# reported deploys of cosmos/v1 and cosmos/v2 as successful but never stored them; cosmos/v3 is the live one. Check the
# realm on gnoweb before relying on a deploy.
#   DRY_RUN=1      stage and print the path without broadcasting
#   PUBLISH=1      after deploying, publish the release below and the dApp shelf
set -euo pipefail
KEY_NAME="${1:?Usage: bash scripts/deploy-gno.sh <key-name> [namespace]}"
GNOKEY_BIN="${GNOKEY_BIN:-gnokey}"
REMOTE="${GNO_REMOTE:-https://rpc.onyx.testnets.gno.land:443}"
CHAIN_ID="${GNO_CHAIN_ID:-onyx-1}"
GAS_FEE="${GNO_GAS_FEE:-50000ugnot}"
GAS_WANTED="${GNO_GAS_WANTED:-30000000}"
MAX_DEPOSIT="${GNO_MAX_DEPOSIT:-5000000ugnot}"
PKG_VERSION="${GNO_PKG_VERSION:-v1}"
[[ "$PKG_VERSION" =~ ^v[0-9]+$ ]] || { echo "ERROR: GNO_PKG_VERSION must look like v1" >&2; exit 2; }
DRY_RUN="${DRY_RUN:-0}"
PUBLISH="${PUBLISH:-0}"
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
NAMESPACE="${2:-}"
if [ -z "$NAMESPACE" ]; then
  NAMESPACE="$("$GNOKEY_BIN" list | awk -v k="$KEY_NAME" '$2 == k || $2 == k"," {for(i=1;i<=NF;i++) if($i ~ /^g1[a-z0-9]+$/) {print $i; exit}}')"
  [ -n "$NAMESPACE" ] || { echo "ERROR: could not resolve the g1 address of key '$KEY_NAME'; pass [namespace]" >&2; exit 2; }
fi
STAGE="$(mktemp -d)"
trap 'case "$STAGE" in "${TMPDIR:-/tmp}"/tmp.*) rm -rf -- "$STAGE" ;; esac' EXIT
dst="$STAGE/cosmos"
mkdir -p "$dst"
cp "$REPO"/gno.land/r/arobi/cosmos/*.gno "$REPO"/gno.land/r/arobi/cosmos/gnomod.toml "$dst"/
rm -f "$dst"/*_test.gno
PKGPATH="gno.land/r/${NAMESPACE}/cosmos/${PKG_VERSION}"
for f in "$dst"/*.gno "$dst"/gnomod.toml; do
  sed -i.bak -e "s|gno.land/r/arobi/cosmos|${PKGPATH}|g" -e "s|/r/arobi/cosmos|/r/${NAMESPACE}/cosmos/${PKG_VERSION}|g" "$f"
  rm -f "$f.bak"
done
echo "=== $PKGPATH on $CHAIN_ID ($REMOTE) ==="
if [ "$DRY_RUN" = 1 ]; then
  grep -h -E '^module|/r/' "$dst"/gnomod.toml "$dst"/render.gno | sed 's/^[[:space:]]*/    /' | sort -u | head -n 12
  echo "=== Dry run: nothing was broadcast ==="
  exit 0
fi
"$GNOKEY_BIN" maketx addpkg --pkgpath "$PKGPATH" --pkgdir "$dst" --max-deposit "$MAX_DEPOSIT" \
  --remote "$REMOTE" --chainid "$CHAIN_ID" --gas-fee "$GAS_FEE" --gas-wanted "$GAS_WANTED" --broadcast "$KEY_NAME"

call() {
  local func="$1"; shift
  local args=()
  for a in "$@"; do args+=(--args "$a"); done
  "$GNOKEY_BIN" maketx call --pkgpath "$PKGPATH" --func "$func" "${args[@]}" \
    --remote "$REMOTE" --chainid "$CHAIN_ID" --gas-fee "$GAS_FEE" --gas-wanted 8000000 --broadcast "$KEY_NAME"
}

if [ "$PUBLISH" = 1 ]; then
  # Wait until the new realm renders: a call that lands before the nodes have loaded it can fail.
  echo "=== waiting for $PKGPATH to render ==="
  for _ in $(seq 1 24); do
    if "$GNOKEY_BIN" query vm/qrender --data "${PKGPATH}:" --remote "$REMOTE" 2>/dev/null | grep -q '^data:'; then break; fi
    sleep 5
  done
  # Cosmos 0.3.2 for Windows x64 (2026-12-10): the same facts as https://aura-genesis.org/cosmos and the signed feed
  # https://downloads.aura-genesis.org/cosmos-browser/latest.json (key cosmos-browser:1bdc6d20171ba490).
  call PublishRelease 0.3.2 windows-x64 19aca8aeb21f5c66a8c13bd77386bc18bc93dfb7f2ca5fbf54c437414fa3e07d 3967849 \
    https://downloads.aura-genesis.org/cosmos-browser/0.3.2/Cosmos_0.3.2_x64-setup.exe cosmos-browser:1bdc6d20171ba490
  call AddDapp whisper "Arobi Whisper" https://possumxi.github.io/arobi-whisper/web/ \
    "gno.land/r/${NAMESPACE}/whisper/v2" "End-to-end encrypted messages, tips and hash-locked escrows on gno.land."
  call AddDapp immaculate-sdk "Immaculate SDK Agent Builder" https://github.com/PossumXI/immaculate-sdk-agent-builder \
    "gno.land/r/${NAMESPACE}/assurance/v2" "Governed AI agents on gno.land: grants, checkpoints and a public evidence trail."
fi
echo "Explorer: https://$( [ "$CHAIN_ID" = gnoland-1 ] && echo gno.land || echo onyx.testnets.gno.land )/r/${NAMESPACE}/cosmos/${PKG_VERSION}"

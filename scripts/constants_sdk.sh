#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later

set -euo pipefail

USAGE="Usage: $0 generate | $0 check"
TSX_VERSION="4.23.15"

fail() {
  echo "$1" >&2
  exit "${2:-1}"
}

MODE="${1:-}"
if [[ $# -ne 1 || ( "$MODE" != "generate" && "$MODE" != "check" ) ]]; then
  fail "$USAGE" 64
fi

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

FLUXER_DIR="${FLUXER_DIR:-../fluxer}"
[[ -f "$FLUXER_DIR/fluxer_common/js/fluxer-constants/package.json" ]] \
  || fail "upstream constants not found in $FLUXER_DIR/fluxer_common/js/fluxer-constants; set FLUXER_DIR to a fluxer checkout"
FLUXER_DIR="$(cd "$FLUXER_DIR" && pwd)"

command -v dart >/dev/null 2>&1 || fail "dart not found"
command -v npx >/dev/null 2>&1 || fail "npx not found; install Node.js"

GENERATED=(
  lib/constants
  lib/constants.dart
  lib/gateway_client/gateway_opcodes.dart
)

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

cat > "$tmp/tsconfig.json" <<JSON
{
  "compilerOptions": {
    "paths": {
      "@fluxer/constants/*": ["$FLUXER_DIR/fluxer_common/js/fluxer-constants/*"]
    }
  }
}
JSON

npx --yes "tsx@$TSX_VERSION" --tsconfig "$tmp/tsconfig.json" scripts/constants/dump.ts > "$tmp/constants.json"

mkdir -p "$tmp/lib"
dart run scripts/constants/write_dart.dart "$tmp/constants.json" "$tmp/lib"
dart format "$tmp/lib" >/dev/null

if [[ "$MODE" == "generate" ]]; then
  rm -rf lib/constants
  for path in "${GENERATED[@]}"; do
    mkdir -p "$(dirname "$path")"
    cp -R "$tmp/$path" "$path"
  done
  echo "Generated constants from $FLUXER_DIR/fluxer_common/js/fluxer-constants."
  exit 0
fi

status=0
for path in "${GENERATED[@]}"; do
  diff -ru "$path" "$tmp/$path" || status=1
done
[[ "$status" == 0 ]] || fail "generated constants are out of date with $FLUXER_DIR; run: scripts/constants_sdk.sh generate"
echo "Generated constants are up to date."

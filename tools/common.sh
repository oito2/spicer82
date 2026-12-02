#!/usr/bin/env bash
# Shared helpers for the tools/ scripts. Sourced, not run.

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PREFIX="${PREFIX:-$HOME/.local}"
APP_DATADIR="$PREFIX/share/spicer82"
LOCALEDIR="$PREFIX/share/locale"
DESKTOP_ID="com.oito2.Spicer82.Appearance"
export ROOT PREFIX APP_DATADIR LOCALEDIR DESKTOP_ID

die() {
  echo "error: $*" >&2
  exit 1
}

# Prints "applets" or "extensions" for a spice UUID found under spices/.
spice_kind() {
  local uuid="$1" kind
  for kind in applets extensions; do
    if [[ -d "$ROOT/spices/$kind/$uuid" ]]; then
      echo "$kind"
      return 0
    fi
  done
  die "spice not found under spices/: $uuid"
}

# Directory installed by Cinnamon for the spice (the Spices "files/<uuid>" folder).
spice_src() {
  local uuid="$1"
  echo "$ROOT/spices/$(spice_kind "$uuid")/$uuid/files/$uuid"
}

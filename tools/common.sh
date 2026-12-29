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
# Call it in an assignment of its own: inside another command, its failure is lost.
spice_kind() {
  local uuid="$1" kind
  # The UUID becomes part of paths that the scripts delete, so no slashes.
  [[ "$uuid" =~ ^[A-Za-z0-9._-]+@[A-Za-z0-9._-]+$ ]] || die "invalid spice UUID: $uuid"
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
  local uuid="$1" kind src
  kind="$(spice_kind "$uuid")" || exit 1
  src="$ROOT/spices/$kind/$uuid/files/$uuid"
  [[ -d "$src" ]] || die "missing $src"
  echo "$src"
}

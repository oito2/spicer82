#!/usr/bin/env bash
# Removes what install.sh put in place: the app (no argument) or one spice (its UUID).
set -euo pipefail
# shellcheck source=tools/common.sh
source "$(dirname "$0")/common.sh"

if [[ $# -gt 0 && -n "$1" ]]; then
  uuid="$1"
  kind="$(spice_kind "$uuid")"
  rm -rf "$HOME/.local/share/cinnamon/$kind/$uuid"
  find "$HOME/.local/share/locale" -name "$uuid.mo" -delete 2>/dev/null || true
  echo "removed $uuid"
else
  rm -rf "$APP_DATADIR/spicer82"
  rmdir "$APP_DATADIR" 2>/dev/null || true
  rm -f "$PREFIX/bin/spicer82-appearance" "$PREFIX/share/applications/$DESKTOP_ID.desktop"
  find "$LOCALEDIR" -name spicer82.mo -delete 2>/dev/null || true
  echo "removed spicer82-appearance from $PREFIX"
fi

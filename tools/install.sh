#!/usr/bin/env bash
# Installs for the current user: the app (no argument) or one spice (its UUID).
set -euo pipefail
# shellcheck source=tools/common.sh
source "$(dirname "$0")/common.sh"

install_spice() {
  local uuid="$1" src dest
  src="$(spice_src "$uuid")"
  [[ -d "$src" ]] || die "missing $src"
  dest="$HOME/.local/share/cinnamon/$(spice_kind "$uuid")/$uuid"
  rm -rf "$dest"
  mkdir -p "$(dirname "$dest")"
  cp -r "$src" "$dest"
  if [[ -d "$src/po" ]]; then
    local po lang
    for po in "$src"/po/*.po; do
      [[ -e "$po" ]] || continue
      lang="$(basename "$po" .po)"
      mkdir -p "$HOME/.local/share/locale/$lang/LC_MESSAGES"
      msgfmt -o "$HOME/.local/share/locale/$lang/LC_MESSAGES/$uuid.mo" "$po"
    done
  fi
  echo "installed $uuid in $dest (reload with: make reload SPICE=$uuid)"
}

install_app() {
  local po lang
  rm -rf "$APP_DATADIR/spicer82"
  mkdir -p "$APP_DATADIR" "$PREFIX/bin" "$PREFIX/share/applications"
  cp -r "$ROOT/app/spicer82" "$APP_DATADIR/"
  find "$APP_DATADIR/spicer82" -name __pycache__ -prune -exec rm -rf {} +
  sed -e "s|@pythondir@|$APP_DATADIR|" -e "s|@localedir@|$LOCALEDIR|" \
    "$ROOT/app/spicer82-appearance.in" >"$PREFIX/bin/spicer82-appearance"
  chmod 755 "$PREFIX/bin/spicer82-appearance"
  for po in "$ROOT"/po/*.po; do
    [[ -e "$po" ]] || continue
    lang="$(basename "$po" .po)"
    mkdir -p "$LOCALEDIR/$lang/LC_MESSAGES"
    msgfmt -o "$LOCALEDIR/$lang/LC_MESSAGES/spicer82.mo" "$po"
  done
  msgfmt --desktop -d "$ROOT/po" \
    --template "$ROOT/app/data/$DESKTOP_ID.desktop.in" \
    -o "$PREFIX/share/applications/$DESKTOP_ID.desktop"
  echo "installed spicer82-appearance in $PREFIX (run: spicer82-appearance)"
}

if [[ $# -gt 0 && -n "$1" ]]; then
  install_spice "$1"
else
  install_app
fi

#!/usr/bin/env bash
# Asks the running Cinnamon to reload one spice (its UUID), or the theme ("theme").
set -euo pipefail
# shellcheck source=tools/common.sh
source "$(dirname "$0")/common.sh"

[[ $# -gt 0 && -n "$1" ]] || die "usage: reload.sh <uuid>|theme"

call() {
  dbus-send --session --print-reply --dest=org.Cinnamon /org/Cinnamon "org.Cinnamon.$1" "${@:2}" >/dev/null
}

if [[ "$1" == theme ]]; then
  call ReloadTheme
  echo "theme reloaded"
  exit 0
fi

kind="$(spice_kind "$1")"
case "$kind" in
  applets) type=APPLET ;;
  extensions) type=EXTENSION ;;
esac
call ReloadXlet "string:$1" "string:$type"
echo "reloaded $1"

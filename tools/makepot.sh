#!/usr/bin/env bash
# Updates the translation template: the app's po/spicer82.pot (no argument)
# or a spice's po/<uuid>.pot (its UUID). Existing .po files are merged.
set -euo pipefail
# shellcheck source=tools/common.sh
source "$(dirname "$0")/common.sh"
cd "$ROOT"

merge() {
  local pot="$1" po
  for po in "$(dirname "$pot")"/*.po; do
    [[ -e "$po" ]] || continue
    msgmerge --quiet --update --backup=none "$po" "$pot"
  done
}

if [[ $# -gt 0 && -n "$1" ]]; then
  uuid="$1"
  src="$(spice_src "$uuid")"
  mkdir -p "$src/po"
  find "$src" -name '*.js' -print0 | sort -z | xargs -0 --no-run-if-empty \
    xgettext --from-code=UTF-8 --language=JavaScript --keyword=_ \
    --package-name="$uuid" --output="$src/po/$uuid.pot"
  merge "$src/po/$uuid.pot"
  echo "updated $src/po/$uuid.pot"
  exit 0
fi

pot=po/spicer82.pot
find app/spicer82 -name '*.py' -print0 | sort -z | xargs -0 \
  xgettext --from-code=UTF-8 --language=Python --keyword=_ --keyword=N_ \
  --add-comments=TRANSLATORS --package-name=spicer82 --output="$pot"
xgettext --join-existing --from-code=UTF-8 --language=Desktop \
  --keyword=Name --keyword=Comment --keyword=Keywords \
  --output="$pot" "app/data/$DESKTOP_ID.desktop.in"
merge "$pot"
echo "updated $pot"

#!/usr/bin/env bash
# Static checks that need no Cinnamon: JSON files, translations, desktop and AppStream files.
set -euo pipefail
# shellcheck source=tools/common.sh
source "$(dirname "$0")/common.sh"
cd "$ROOT"

fail=0
check() {
  if ! "$@"; then
    echo "FAIL: $*" >&2
    fail=1
  fi
}

while IFS= read -r -d '' file; do
  check python3 -m json.tool "$file" >/dev/null
done < <(find layouts spices -name '*.json' -print0)

# Cinnamon requires metadata.json in plain ASCII.
while IFS= read -r -d '' file; do
  if LC_ALL=C grep -q '[^[:print:][:space:]]' "$file"; then
    echo "FAIL: non-ASCII characters in $file" >&2
    fail=1
  fi
done < <(find spices -name metadata.json -print0)

while IFS= read -r -d '' file; do
  check msgfmt -c -o /dev/null "$file"
done < <(find po spices -name '*.po' -print0)

if command -v desktop-file-validate >/dev/null; then
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  cp "app/data/$DESKTOP_ID.desktop.in" "$tmp/$DESKTOP_ID.desktop"
  check desktop-file-validate "$tmp/$DESKTOP_ID.desktop"
else
  echo "skip: desktop-file-validate not installed"
fi

if command -v appstreamcli >/dev/null; then
  check appstreamcli validate --no-net --explain "app/data/$DESKTOP_ID.metainfo.xml.in"
else
  echo "skip: appstreamcli not installed"
fi

[[ $fail -eq 0 ]] && echo "validate: ok"
exit "$fail"

#!/usr/bin/env bash
# Follows Cinnamon's log: ~/.xsession-errors when the session writes it, else the journal.
set -euo pipefail

if [[ -s "$HOME/.xsession-errors" ]]; then
  exec tail -f "$HOME/.xsession-errors"
fi
exec journalctl --follow --output=cat _COMM=cinnamon _COMM=cjs

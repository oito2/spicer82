#!/usr/bin/env bash
# Copies the working tree to the test VM over SSH, for changes not pushed yet.
# Needs sshd in the VM. Set SPICER82_VM=user@host (and optionally SPICER82_VM_DIR).
set -euo pipefail
# shellcheck source=tools/common.sh
source "$(dirname "$0")/common.sh"

[[ -n "${SPICER82_VM:-}" ]] || die "set SPICER82_VM=user@host"
dest="${SPICER82_VM_DIR:-spicer82}"
rsync -a --delete --exclude .git/ --exclude node_modules/ --exclude __pycache__/ \
  --exclude tmp/ "$ROOT/" "$SPICER82_VM:$dest/"
echo "synced to $SPICER82_VM:$dest (then run make install in the VM)"

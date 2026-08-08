#!/usr/bin/env bash
# Build the uploadable skill bundle: one zip with vdclip/SKILL.md at its root.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p dist
rm -f dist/vdclip.zip
(cd skills && zip -qr ../dist/vdclip.zip vdclip -x '.*' -x '__MACOSX/*')
unzip -tqq dist/vdclip.zip
echo "built dist/vdclip.zip"

#!/usr/bin/env bash
# Build the Receipts Board for triplepasslabs.com/tallylock/board/ with TallyLock 0.3.10 or later. The page is what `tallylock board` writes:
# the font, the icon and the links to the site come from registry/board.json. Usage: build_site.sh OUT_DIR
set -euo pipefail
cd "$(dirname "$0")"
out=${1:?output directory}
[ -s registry/board.json ] || { echo "registry/board.json is missing"; exit 1; }
tallylock registry verify registry --json > /dev/null
tallylock board registry --out "$out" --json > /dev/null
grep -q '<link rel="canonical" href="https://triplepasslabs.com/tallylock/board/">' "$out/index.html" || { echo "the page does not have the words of registry/board.json: is this TallyLock 0.3.10 or later?"; exit 1; }

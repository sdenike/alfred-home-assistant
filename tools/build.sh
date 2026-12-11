#!/bin/sh
# Package workflow/ as dist/Home.alfredworkflow (a zip). prefs.plist (your address and token) is never included.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
mkdir -p "$root/dist"
out="$root/dist/Home.alfredworkflow"
rm -f "$out"
cd "$root/workflow"
zip -qr -X "$out" . -x 'prefs.plist' -x '.DS_Store' -x '*/.DS_Store'
echo "$out"

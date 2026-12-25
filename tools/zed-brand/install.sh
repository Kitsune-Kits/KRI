#!/bin/sh
set -e
DEST="$HOME/.config/zed"
mkdir -p "$DEST/themes"
cp "$(dirname "$0")/settings.json" "$DEST/settings.json"
cp "$(dirname "$0")"/themes/*.json "$DEST/themes/"
echo "Zed brand kit installed. Restart Zed, then Cmd-K Cmd-T to pick a Kitsune Modern theme."

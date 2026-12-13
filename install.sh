#!/bin/sh
set -eu
cd "$(dirname "$0")"
mods="${HERDR_APP_HOME:-$HOME/.config/herdr-app}/mods"
mkdir -p "$mods"
src="$mods/sheet-tabs"
dest="$mods/compact-tabs"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
work="$tmp/compact-tabs"
mkdir "$work"
(cd "$src" && cp main.js sidebar.js preview.svg "$work/")
cp mod.json  "$work/"
(cd "$work" && patch -f -F 0 -p1) < mod.patch
herdr-app check "$work"
mkdir "$dest"
cp "$work"/* "$dest/"

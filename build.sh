#!/bin/sh
# Rebuild the private prototype from the exact upstream revision.
set -eu
here=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
out="$PWD/aware"
[ ! -e "$out" ] || { echo "Refusing to overwrite $out" >&2; exit 1; }
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git clone -q https://github.com/tehn/awake.git "$tmp/awake"
cd "$tmp/awake"
git -c advice.detachedHead=false checkout -q 19c68fef950e2d54bee5add49cd5612074a9a99e
git apply --check "$here/aware.patch"
git apply "$here/aware.patch"
mkdir "$out"
cp awake.lua "$out/aware.lua"
cp -R lib "$out/lib"
echo "Built $out; copy that folder into the Norns dust/code share."

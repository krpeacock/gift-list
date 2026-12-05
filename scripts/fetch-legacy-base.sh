#!/usr/bin/env bash
# Some transitive Motoko dependencies (json, json-float, encoding,
# parser-combinators) are still written against mo:base 0.7.3 and import it as
# `mo:base-0.7.3`, which mops cannot resolve on its own.
#
# dfx.json passes it as an extra package:
#   --package base-0.7.3 .mops/base-0.7.3/src
#
# so run this once after `mops install` (and after any `.mops` wipe).
set -euo pipefail

cd "$(dirname "$0")/.."

dest=".mops/base-0.7.3"
if [ -d "$dest/src" ]; then
  echo "already present: $dest"
  exit 0
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

curl -fsSL "https://codeload.github.com/dfinity/motoko-base/tar.gz/refs/tags/moc-0.7.3" -o "$tmp/base.tgz"
tar -xzf "$tmp/base.tgz" -C "$tmp"
mkdir -p "$dest"
cp -R "$tmp/motoko-base-moc-0.7.3/src" "$dest/"
echo "fetched mo:base 0.7.3 into $dest/src"

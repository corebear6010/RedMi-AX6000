#!/bin/sh

set -e

tarfile="$1"
alias_dir="sysupgrade-xiaomi_redmi-router-ax6000-ubootmod"
tmpdir="$(mktemp -d)"

trap 'rm -rf "$tmpdir"' EXIT

mkdir -p "$tmpdir/$alias_dir"
printf 'BOARD=xiaomi,redmi-router-ax6000-ubootmod\n' > "$tmpdir/$alias_dir/CONTROL"
tar -rf "$tarfile" -C "$tmpdir" "$alias_dir"

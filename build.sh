#!/bin/bash
# Runs every example, then the Yasin program that writes site/index.html.
# YASIN can name a compiler. Without it, a fixed version of Yasin is downloaded and built once.
set -euo pipefail
cd "$(dirname "$0")"
version=8bba76e
yasin=${YASIN:-build/yasin-$version/build/yasin}
mkdir -p build
if [ -z "${YASIN:-}" ] && [ ! -x "$yasin" ]; then
    [ -d "build/yasin-$version" ] || git clone -q https://github.com/Azzam-Alrashed/Yasin.git "build/yasin-$version"
    git -C "build/yasin-$version" checkout -q "$version"
    make -s -C "build/yasin-$version"
fi
for example in أمثلة/*.يس; do
    "$yasin" نفّذ "$example" > "build/$(basename "$example" .يس).txt"
done
"$yasin" نفّذ موقع.يس

#!/bin/bash
# Builds the site and checks that the page is complete.
set -euo pipefail
cd "$(dirname "$0")"
./build.sh
page=site/index.html
need() { grep -qF -- "$1" "$page" || { echo "missing in the page: $1"; exit 1; }; }
need '<title>ياسين'
need 'أهلًا يا سارة'
need '٧ × ١٠ = ٧٠'
need '********'
need 'git clone https://github.com/Azzam-Alrashed/Yasin.git'
need '</html>'
[ "$(grep -o 'class="output"' "$page" | wc -l)" -eq 3 ] || { echo 'expected three outputs'; exit 1; }
echo 'the page is complete'

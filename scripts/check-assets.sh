#!/usr/bin/env bash
set -euo pipefail
test -s site/index.html
grep -qi '</html>' site/index.html
for f in $(find site -name '*.json'); do jq empty "$f"; done
for f in $(find site -name '*.js'); do node --check "$f"; done
for f in $(find site -name '*.css'); do test -s "$f"; done
echo "Asset checks passed"

#!/usr/bin/env bash
# Refresh the dataset from the live site. The site is the source of truth.
set -euo pipefail
cd "$(dirname "$0")/.."
BASE=https://mallorcacyclinglab.com/data
LIST="$(mktemp)"
curl -fsS -o data/climbs.csv "$BASE/climbs.csv"
curl -fsS -o data/climbs.json "$BASE/climbs.json"
python3 - <<'PY' > "$LIST"
import json
for c in json.load(open('data/climbs.json'))['climbs']:
    if c.get('profileCsvUrl'):
        print(c['profileCsvUrl'])
PY
rm -f data/profiles/*.csv
while read -r url; do
    curl -fsS -o "data/profiles/$(basename "$url")" "$url"
done < "$LIST"

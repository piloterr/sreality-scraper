#!/usr/bin/env bash
# Sreality Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/sreality/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.sreality.cz/detail/prodej/byt/1+kk/karvina-karvina-tr-17-listopadu/85155916

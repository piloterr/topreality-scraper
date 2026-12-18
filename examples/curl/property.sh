#!/usr/bin/env bash
# Top Reality Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/topreality/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.topreality.sk/posledny-byt-na-predaj-teraz-za-mimoriadne-vyhodnu-cenu-galanta-r-centrum-r9232373.html

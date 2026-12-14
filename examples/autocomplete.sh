#!/usr/bin/env bash
# Up to five candidates by 10-digit number or Arabic name (at least three Arabic letters).
set -euo pipefail
: "${SCR_API_KEY:?Set SCR_API_KEY}"
QUERY="${1:-شركة المثال}" # fictional example

curl --silent --show-error --fail-with-body --get \
  --connect-timeout 5 --max-time 10 \
  "https://saudicrpro.com/api/v1/autocomplete" \
  --data-urlencode "q=${QUERY}" \
  -H "Authorization: Bearer ${SCR_API_KEY}"
echo

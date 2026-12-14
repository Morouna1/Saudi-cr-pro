#!/usr/bin/env bash
# Compare submitted business details with the published record.
set -euo pipefail
: "${SCR_API_KEY:?Set SCR_API_KEY}"

curl --silent --show-error --fail-with-body \
  --connect-timeout 5 --max-time 10 \
  "https://saudicrpro.com/api/v1/matches" \
  -H "Authorization: Bearer ${SCR_API_KEY}" \
  -H "Content-Type: application/json" \
  --data '{
    "unifiedNumber": "7001234567",
    "nameAr": "شركة المثال الافتراضي",
    "city": "الرياض"
  }'
echo

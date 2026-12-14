#!/usr/bin/env bash
# Exact lookup by 10-digit CR or unified business number.
set -euo pipefail
: "${SCR_API_KEY:?Set SCR_API_KEY}"
IDENTIFIER="${1:-7001234567}" # fictional example

curl --silent --show-error --fail-with-body \
  --connect-timeout 5 --max-time 10 \
  "https://saudicrpro.com/api/v1/lookup/${IDENTIFIER}" \
  -H "Authorization: Bearer ${SCR_API_KEY}"
echo

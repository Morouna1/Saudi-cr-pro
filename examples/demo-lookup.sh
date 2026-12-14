#!/usr/bin/env bash
# Public demo lookup, no API key. Shared demo limits apply, for trying the service only.
set -euo pipefail
IDENTIFIER="${1:-7001234567}" # fictional example
curl --silent --show-error --max-time 10 "https://saudicrpro.com/api/registry/lookup/${IDENTIFIER}"
echo

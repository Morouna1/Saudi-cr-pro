#!/usr/bin/env bash
# Active release metadata. Public, no API key needed.
set -euo pipefail
curl --silent --show-error --fail-with-body --max-time 10 "https://saudicrpro.com/api/registry/meta"
echo

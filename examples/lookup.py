"""Exact lookup with the Python standard library. Usage: python3 examples/lookup.py 7001234567"""
import json
import os
import sys
import urllib.error
import urllib.parse
import urllib.request

identifier = sys.argv[1] if len(sys.argv) > 1 else "7001234567"  # fictional example
key = os.environ.get("SCR_API_KEY")
if not key:
    sys.exit("Set SCR_API_KEY")

request = urllib.request.Request(
    "https://saudicrpro.com/api/v1/lookup/" + urllib.parse.quote(identifier),
    headers={"Authorization": "Bearer " + key},
)

try:
    with urllib.request.urlopen(request, timeout=10) as response:
        data = json.load(response)
        record = data["record"]
        print(record["nameAr"], record["unifiedNumber"], record["crNumber"])
        print("Period:", data["source"]["periodLabel"], "Looked up:", data["lookedUpAt"])
except urllib.error.HTTPError as error:
    if error.code == 404:
        print("Not in the active published snapshot. Not found does not mean inactive.")
    else:
        sys.exit(f"Lookup failed with HTTP {error.code}")

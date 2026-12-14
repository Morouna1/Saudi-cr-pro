# Saudi CR Pro

Saudi commercial registration (CR) lookup API for developers. Look up a Saudi business by its CR number or unified business number, search by Arabic legal name, and compare submitted business details with published records.

Built for supplier onboarding, B2B signup forms, CRM checks and other business workflows. Works from any server-side language over HTTPS and JSON.

**Free demo lookup, no account required:** [saudicrpro.com/demo](https://saudicrpro.com/demo)

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![API docs](https://img.shields.io/badge/API-docs-blue.svg)](https://saudicrpro.com/docs)
[![WordPress plugin](https://img.shields.io/badge/WordPress-Contact%20Form%207-21759b.svg)](https://wordpress.org/plugins/saudi-cr-pro-business-forms/)
[![OpenAPI](https://img.shields.io/badge/OpenAPI-spec-6ba539.svg)](https://saudicrpro.com/api/openapi.json)

> Saudi CR Pro is an independent service, part of Morouna Business Services Company. It is not affiliated with or endorsed by the Saudi Ministry of Commerce. Results come from dated quarterly snapshots of officially published Ministry of Commerce records.

---

## What it does

- **Lookup** one business by its 10-digit CR number or unified business number.
- **Autocomplete** up to five candidate businesses by number or Arabic legal name, so a user can pick the right one.
- **Compare** details a user submitted (identifiers, Arabic name, city, region) with the published record, field by field.
- **Metadata** about the active published release, such as its period and source.
- **WordPress**: [Saudi CR Pro Business Forms](https://wordpress.org/plugins/saudi-cr-pro-business-forms/) adds business lookup to Contact Form 7.

Every result includes the data period it comes from and the lookup time.

---

## Quick start

1. Create an account at [saudicrpro.com](https://saudicrpro.com/auth?mode=register) and verify your email. New accounts get a 60-day trial.
2. Copy a new API key from Dashboard, API Keys. Keys are shown once, so store it safely.
3. Call the API from your server. Never put the key in browser code.

API base: `https://saudicrpro.com/api`

Send exactly one credential header: `Authorization: Bearer YOUR_API_KEY` or `x-api-key: YOUR_API_KEY`.

### curl

~~~bash
export SCR_API_KEY="YOUR_API_KEY"

curl --silent --show-error --fail-with-body \
  "https://saudicrpro.com/api/v1/lookup/7001234567" \
  -H "Authorization: Bearer $SCR_API_KEY"
~~~

### JavaScript (Node.js 18+)

~~~js
const identifier = "7001234567"; // fictional example

const response = await fetch(
  "https://saudicrpro.com/api/v1/lookup/" + encodeURIComponent(identifier),
  {
    headers: { Authorization: "Bearer " + process.env.SCR_API_KEY },
    signal: AbortSignal.timeout(10000),
  }
);

const data = await response.json();

if (response.status === 404) {
  console.log("Not in the active published snapshot. Not found does not mean inactive.");
} else if (!response.ok) {
  console.error("Lookup failed", response.status, data.error);
} else {
  console.log(data.record.nameAr);
  console.log(data.source.periodLabel, data.lookedUpAt);
}
~~~

### Python 3

~~~python
import json
import os
import urllib.error
import urllib.request

identifier = "7001234567"  # fictional example
request = urllib.request.Request(
    "https://saudicrpro.com/api/v1/lookup/" + identifier,
    headers={"Authorization": "Bearer " + os.environ["SCR_API_KEY"]},
)

try:
    with urllib.request.urlopen(request, timeout=10) as response:
        data = json.load(response)
        print(data["record"]["nameAr"])
        print(data["source"]["periodLabel"], data["lookedUpAt"])
except urllib.error.HTTPError as error:
    if error.code == 404:
        print("Not in the active published snapshot. Not found does not mean inactive.")
    else:
        print("Lookup failed", error.code)
~~~

More snippets are in [`examples/`](examples).

---

## Example response

Fictional example from the API documentation.

~~~json
{
  "record": {
    "unifiedNumber": "7001234567",
    "crNumber": "1010123456",
    "nameAr": "شركة المثال الافتراضي",
    "recordType": "رئيسي",
    "legalEntityCategory": "شركة",
    "legalEntityDetail": "شركة ذات مسؤولية محدودة",
    "capital": "100000.00",
    "region": "الرياض",
    "city": "الرياض",
    "createdAt": null,
    "matchType": "unified_number"
  },
  "source": {
    "snapshotId": 123,
    "importedAt": "2026-04-14T09:00:00.000Z",
    "periodLabel": "2026 Q1 (illustrative)",
    "periodStart": "2026-01-01",
    "periodEnd": "2026-03-31",
    "sourceName": "Saudi Ministry of Commerce — Active Commercial Registrations",
    "sourceUrl": "https://mc.gov.sa/en/OpenData/pages/default.aspx",
    "rowCount": 1,
    "publicationDate": null,
    "disclaimer": "Matched against official published Ministry of Commerce records for this release. This is not a real-time official verification or a certified commercial registration extract."
  },
  "lookedUpAt": "2026-04-15T10:00:00.000Z"
}
~~~

---

## Endpoints

| Endpoint | Auth | Purpose |
|---|---|---|
| `GET /api/v1/lookup/{identifier}` | API key | One record for a 10-digit CR or unified business number |
| `GET /api/v1/autocomplete?q=...` | API key | Up to five candidates for a 10-digit number or at least three Arabic letters |
| `POST /api/v1/matches` | API key | Compare submitted details with the published record |
| `GET /api/registry/meta` | Public | Active release period and source information |
| `GET /api/registry/lookup/{identifier}` | Public demo or API key | Website lookup route, used by the free demo |
| `GET /api/registry/search?q=...&limit=...` | Public demo or API key | Website search route, `limit` 1 to 20 |

Full reference, field dictionary and error handling: [saudicrpro.com/docs](https://saudicrpro.com/docs) (Arabic: [docs?lang=ar](https://saudicrpro.com/docs?lang=ar)). Machine-readable spec: [openapi.json](https://saudicrpro.com/api/openapi.json).

### Autocomplete

~~~bash
curl --silent --show-error --get "https://saudicrpro.com/api/v1/autocomplete" \
  --data-urlencode "q=شركة المثال" \
  -H "Authorization: Bearer $SCR_API_KEY"
~~~

Show the candidates to the user and let them choose. Do not pick the first candidate automatically.

### Compare

~~~bash
curl --silent --show-error "https://saudicrpro.com/api/v1/matches" \
  -H "Authorization: Bearer $SCR_API_KEY" \
  -H "Content-Type: application/json" \
  --data '{
    "unifiedNumber": "7001234567",
    "nameAr": "شركة المثال الافتراضي",
    "city": "الرياض"
  }'
~~~

The response includes `matchStatus` (`exact_match`, `likely_match`, `mismatch`, `needs_review`, `no_snapshot_result`) and field-by-field checks. Agreement is not proof of ownership or authority.

---

## Record fields

| Field | Meaning |
|---|---|
| `unifiedNumber` | 10-digit unified business number, a string |
| `crNumber` | CR number, or `null` |
| `nameAr` | Arabic legal name as published, not translated |
| `recordType` | Source record classification |
| `legalEntityCategory`, `legalEntityDetail` | Legal form as published |
| `capital` | Capital as a decimal string, or `null` |
| `region`, `city` | Published region and city, may be empty |
| `createdAt` | Business creation date, or `null` |
| `source.periodLabel` | Published data period |
| `lookedUpAt` | Time the response was generated, not the publication date |

---

## Errors

| Status | Meaning |
|---|---|
| 400 | Invalid input or conflicting credential headers |
| 401 | Missing, invalid or revoked key |
| 403 | Account not verified, disabled or access expired |
| 404 | Not in the active snapshot. This does not mean inactive |
| 409 | On comparison, the selected release changed. Search and select again |
| 429 | Rate limit (wait for `Retry-After`) or account allowance reached (contact support) |
| 503 | Service unavailable. Not the same as not found |

---

## Limits

- Account API: 60 requests per minute and a cumulative allowance of 1,000,000 admitted requests per account, shared across keys.
- Public demo: shared abuse-protection limits per IP address. The demo is for trying the service, not for production use.
- Bulk verification and export are not supported.

See the [fair-use policy](https://saudicrpro.com/fair-use) and [pricing](https://saudicrpro.com/pricing).

---

## Data source and limitations

Saudi CR Pro uses dated quarterly snapshots of officially published Saudi Ministry of Commerce commercial registration records.

- It does not provide live official verification, certified extracts, or a guarantee of a business's current legal status.
- A found record does not prove current activity. A record not found does not mean the business is inactive.
- Results are not proof of ownership, signing authority, VAT registration, credit status or a national address.
- The API returns business CR and unified business numbers, not personal national IDs or residency numbers.
- For current official status or a certified extract, use the Ministry of Commerce inquiry service.

Details: [Data source and updates](https://saudicrpro.com/support#data-source) and [Quarterly records explained](https://saudicrpro.com/knowledge/quarterly-records).

---

## Links

- Website: [saudicrpro.com](https://saudicrpro.com)
- API documentation: [saudicrpro.com/docs](https://saudicrpro.com/docs)
- Free demo: [saudicrpro.com/demo](https://saudicrpro.com/demo)
- Free tools: [saudicrpro.com/free-tools](https://saudicrpro.com/free-tools)
- WordPress plugin: [Saudi CR Pro Business Forms](https://wordpress.org/plugins/saudi-cr-pro-business-forms/)
- Knowledge: [saudicrpro.com/knowledge](https://saudicrpro.com/knowledge)
- About: [saudicrpro.com/about](https://saudicrpro.com/about)
- Privacy: [saudicrpro.com/privacy](https://saudicrpro.com/privacy)
- Support: [saudicrpro.com/support](https://saudicrpro.com/support) or support@saudicrpro.com

---

## License

MIT. See [LICENSE](LICENSE). The license covers the example code in this repository, not the Saudi CR Pro service or its data.

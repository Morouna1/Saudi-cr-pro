// Node.js 18+, server only. Run: node examples/lookup.mjs 7001234567
const identifier = process.argv[2] || "7001234567"; // fictional example
const key = process.env.SCR_API_KEY;
if (!key) throw new Error("Set SCR_API_KEY");

const response = await fetch(
  "https://saudicrpro.com/api/v1/lookup/" + encodeURIComponent(identifier),
  { headers: { Authorization: "Bearer " + key }, signal: AbortSignal.timeout(10000) }
);
const data = await response.json();

if (response.status === 404) {
  console.log("Not in the active published snapshot. Not found does not mean inactive.");
} else if (!response.ok) {
  console.error("Lookup failed", response.status, data.error);
  process.exitCode = 1;
} else {
  console.log({
    nameAr: data.record.nameAr,
    unifiedNumber: data.record.unifiedNumber,
    crNumber: data.record.crNumber,
    city: data.record.city,
    period: data.source.periodLabel,
    lookedUpAt: data.lookedUpAt,
  });
}

---
name: sally-compliance
description: Use when the person asks about safety or compliance in Sally - a driver's hours of service, log problems, expiring licenses, medical cards or other documents, the Shield compliance score and findings, the carrier's standing with FMCSA, or IFTA fuel tax.
---

# Staying legal in Sally

Follow the ground rules in `sally-fleet` (look it up, confirm changes in two steps).

## Hours of service

- `get-driver-hos` gives a driver's remaining drive, duty and weekly hours. Quote the numbers the
  tool returns; do not work out hours yourself.
- `get-hos-log-fixes` lists log problems that need a correction.

## Papers and expirations

`get-document-compliance` shows what is expired or about to expire (license, medical card,
registration, insurance). List the soonest first, with the date and who it belongs to.

## Shield

`get-shield-score` is the fleet's compliance score; `get-shield-findings` lists what is pulling
it down. Lead with the findings that carry the most risk and say what clears each one.

## The carrier and fuel tax

- `get-carrier-standing` shows the company's own standing (authority, insurance on file, safety
  rating).
- `get-ifta-summary` and `get-ifta-state-breakdown` give miles and gallons by state for a
  quarter.

Sally reports what the records show. It is not legal advice: for a question about what a rule
requires, say so and point the person to their safety manager or the regulation.

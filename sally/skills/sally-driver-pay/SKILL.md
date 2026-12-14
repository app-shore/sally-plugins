---
name: sally-driver-pay
description: Use when the person asks about driver pay in Sally - what a driver earned, a settlement or pay statement, deductions, how a driver is paid, which settlements are waiting for approval, or approving one.
---

# Driver pay in Sally

Follow the ground rules in `sally-fleet` (look it up, confirm changes in two steps).

- `query-settlements` lists settlements by driver, period or status. `get-settlement-detail`
  shows one statement: loads, miles or percentage, additions, deductions and net pay.
- `get-settlement-summary` gives the totals for a period: what is draft, approved and paid.
- `get-driver-pay-structure` explains how a driver is paid (by the mile, percentage, flat, hybrid
  or salary). Read it before explaining why a number is what it is.

## Answering "what did they earn"

Give gross, each deduction by name, then net. If a load the person expects is missing, check
whether it was delivered inside the pay period before calling it an error.

## Approving

If `approve-settlement` is not among your tools, tell the person to approve it in Sally, under Pay.
Approving a settlement is a sensitive change. Say the driver, the period and the net pay, wait
for a yes, and expect a PIN approval link. Pay is personal: only share a driver's pay with the
person who asked, and never compare drivers' pay unless they ask for exactly that.

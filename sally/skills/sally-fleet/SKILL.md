---
name: sally-fleet
description: Use for any question or task in Sally, the trucking fleet system (loads, drivers, trucks, customers, invoices, driver pay, alerts, compliance). The ground rules every Sally task follows - look things up instead of guessing, how a change is confirmed in two steps, and the words a fleet office uses. Read this first, then the Sally skill for the job at hand.
---

# Working a fleet in Sally

Sally is the system a US trucking company runs on. The Sally tools act as the person who signed
in, on their company only, with their role. A dispatcher sees what a dispatcher sees.

## Look it up, never guess

- Load, invoice, settlement and driver numbers come from the tools. If a search finds nothing,
  say so and ask for another detail (customer, date, city). Do not make up a number.
- Start broad, then narrow: find the load or driver first, then ask for its details.
- Money is US dollars. Times are in the fleet's time zone unless a result says otherwise.
- When several things match ("the Dallas load"), list the matches and ask which one.

## Changes take two steps

Any tool that changes something answers the first call with `status: hitl_required`, a
`token` and a `card`. Nothing has changed yet.

1. Read the person the card: its title, then each row, and the message in full if it has one.
   It names the load, invoice or driver, the amount, and who gets an email or a text.
2. Wait for a clear yes.
3. Call the same tool again with the same arguments plus `_confirmToken` set to that token.

A normal change rests on you asking and waiting for the yes. If the answer also has
`stepUpRequired` and an `approvalUrl`, the change can't be undone and needs the person's PIN.
Give them the link, wait until they say it is approved, then make the second call. Never make the
second call on your own, and never reuse a token for different arguments. If the second call
answers with an error, tell the person what its message says; nothing was changed.

## How a fleet office talks

- A **load** goes from booked to assigned, in transit, delivered, then invoiced. "Cover a load"
  means find a driver and truck for it.
- **HOS** is hours of service: how long a driver may still drive today and this week. Check it
  before suggesting a driver for a load.
- A **rate con** is the broker's rate confirmation, **BOL** the bill of lading, **POD** the proof
  of delivery. An invoice usually needs the rate con and the POD.
- **Detention** is paid waiting time at a shipper or receiver. **Lumper** is a paid unloading fee.
- A **settlement** is a driver's pay statement for a period.
- **Factoring** means the invoice is sold to a factoring company that pays the fleet early.

## Good answers

- Lead with the answer, then the two or three facts behind it (load number, driver, time, amount).
- For lists, show a short table and say how many more there are.
- If a tool returns an error, say what it said in plain words. Do not try another tool to get
  around a refusal: it usually means the person's role or plan does not allow it.
- If none of your tools does what the person asks, such as adding a driver, say it is done in Sally.

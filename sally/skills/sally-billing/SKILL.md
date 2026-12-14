---
name: sally-billing
description: Use when the person is billing or collecting in Sally - what is ready to invoice, building or sending an invoice, what is unpaid or overdue, how a customer pays, recording a payment or a short-pay, a promise to pay, or sending an invoice to a factoring company.
---

# Delivered to paid in Sally

Follow the ground rules in `sally-fleet` (look it up, confirm changes in two steps).

## What can be invoiced

- `get-billing-readiness` shows delivered loads and what each still needs (usually the proof of
  delivery or the rate confirmation). Say what is missing before offering to invoice.
- `generate-invoice` builds a draft from a delivered load. `get-invoice-packet` shows the
  documents that will go with it.

## Sending

`send-invoice` emails the customer and cannot be unsent. Before the yes, say the invoice number,
the customer, the amount and who receives it.

## Who owes what

- `query-invoices` for unpaid and overdue invoices, `get-invoice-summary` for totals.
- `get-customer-payment-stats` shows how a customer really pays (average days, late share). Use
  it when asked who is slow.
- Group by customer, oldest first, with the days overdue.

## Money coming in

- `record-payment` takes the invoice, amount and how it was paid. If the customer paid less than
  the balance, ask whether the gap is accepted (written off as a deduction) or disputed (still
  owed) before recording. Never guess which.
- `record-promise-to-pay` notes a date the customer committed to.

## Factoring

`submit-invoice-to-factor` sends the invoice and its documents to the factoring company;
`get-factor-payouts` shows what the factor has paid. Never record a customer payment on a
factored invoice. If `submit-invoice-to-factor` is not among your tools, the person sends it from
the invoice in Sally.

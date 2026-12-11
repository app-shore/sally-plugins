---
name: sally-dispatch
description: Use when the person is dispatching in Sally - where a load or truck is, whether a load will make its appointment, which loads are late or at risk, who can cover a pickup, assigning a driver and truck, or what needs attention on the board right now.
---

# Dispatching in Sally

Follow the ground rules in `sally-fleet` (look it up, confirm changes in two steps).

## Where is it, will it make it

1. Find the load with `query-loads` (by number, customer, city or status), then `get-load-detail`.
2. For a moving load, `get-route-status` gives the ETA against the appointment, and
   `get-driver-location` where the truck is now.
3. Answer with the appointment time, the ETA, and the gap between them. Say "at risk" only when
   the tool does.

## What needs me now

- `get-alerts` lists what is open, most urgent first. `get-fleet-status` gives the board at a
  glance: who is moving, who is waiting, who is free.
- Lead with the two or three things that cannot wait, then offer the rest.

## Who can cover this load

1. `get-load-detail` for pickup place, time and equipment.
2. `query-drivers` for drivers who are free, then `get-driver-hos` for each candidate. A driver
   without the hours to reach the pickup and run the trip is not a candidate.
3. Offer two or three drivers with the reason for each: hours left, where they are, what they
   are finishing.
4. Assigning is a change: name the load, driver and truck, wait for a yes, then confirm.

Never suggest a driver without checking hours of service first.

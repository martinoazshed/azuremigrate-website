---
title: "Azure VM Resilience: Zone Migration, PPG, or Deferral?"
description: "A practical decision framework for improving resilience of regional Azure VMs, including availability zone migration options for SQL Always On workloads."
pubDate: 2026-06-03
category: "Migration"
tags: ["azure", "virtual-machines", "availability-zones", "sql", "resilience"]
author: "Azure Migrate Team"
image: "/images/azure-vm-resilience.jpg"
---

Organizations often discover late in a migration that key Azure VMs were deployed as single-instance machines with no Availability Zone assignment. For business-critical SQL Server workloads, this creates a clear resilience gap.

This article compares four paths:

- Option 1: Do nothing
- Option 2: Add Proximity Placement Groups (PPG)
- Option 3: Delay zone rebuild
- Option 4: Rebuild or move into Availability Zones now

## Why this matters for SQL Always On

An Always On Availability Group only provides automatic failover when replicas are running, reachable, and quorum is maintained.

If two primary-region SQL nodes sit in the same datacenter without zone separation, a single datacenter event can take both out at once. In that scenario:

- Automatic failover in-region is lost
- Quorum can fail
- Recovery becomes manual and slower
- Data loss risk increases if failover depends on async replication

Availability Zone separation reduces this blast radius and turns a datacenter event into a manageable failover scenario.

## SLA impact in plain terms

- Single-instance VM with Premium SSD: 99.9% SLA (about 8.7 hours/year)
- Multi-zone VM architecture: up to 99.99% SLA (about 52 minutes/year)

SLA percentages do not replace architecture, but they do indicate the difference in expected service continuity.

## Option 1: Do nothing

### Benefits

- No immediate effort
- No schedule disruption

### Risks

- Datacenter-level single point of failure remains
- Unplanned outage windows can be measured in hours
- Potential audit or accreditation concerns for production workloads

Assessment: not recommended for business-critical production systems.

## Option 2: Add Proximity Placement Groups

### Benefits

- Can reduce latency between nodes
- Useful when colocation is the goal

### Limits

PPG is a placement optimization, not a resilience boundary. It does not provide zone-level fault isolation.

Assessment: useful for latency tuning, not a substitute for zone separation.

## Option 3: Delay the zone move

### When it can be acceptable

- The environment is still pre-production
- The deferral is short and has a hard delivery date
- Formal risk acceptance is in place
- Backup and restore have been tested

### Main concern

Deferral without a committed date usually becomes permanent exposure.

Assessment: acceptable only as a bounded, governed short-term exception.

## Option 4: Move to Availability Zones now (recommended)

Two practical implementation paths are common for existing SQL VMs:

- ASR-backed zone move with controlled failover windows
- Parallel zonal build and controlled cutover

For regional VMs, Azure also supports an in-place migration path:

- [Migrate a regional virtual machine to an availability zone](https://learn.microsoft.com/en-us/azure/virtual-machines/migrate-to-availability-zone?tabs=cli)

For SQL Always On, whichever path you choose, execute one node at a time with WSFC and AG coordination.

## Suggested decision framework

Use this checklist before sign-off:

1. Is this workload business critical?
2. Are primary replicas currently zone-separated?
3. Is Azure Backup tested with restore validation?
4. Is there a documented quorum and failover runbook?
5. If deferring, is there a signed risk acceptance and hard date?

If 1 is yes and 2 is no, zone migration should be prioritized.

## Recommended position

For production SQL workloads, proceed with zonal placement in the current delivery window whenever possible. The engineering effort is finite and planned; the risk of remaining non-zonal is open-ended and operationally expensive when incidents occur.

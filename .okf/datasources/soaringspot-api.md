---
type: External API
title: SoaringSpot v1 API
description: Naviter's SoaringSpot v1 REST API — HAL+JSON, HMAC-SHA256 signed, the upstream for all tools.
resource: http://api.soaringspot.com/v1
tags: [external-api, soaringspot, naviter, hal-json]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

The upstream REST API consumed by [ss_server](/modules/ss-server.md), documented at
<http://download.naviter.com/soaringspot/api/index.html>. Every request is signed
with [HMAC-SHA256](/domain/authentication.md) using
[per-competition credentials](/domain/credentials.md). Base URL defaults to
`http://api.soaringspot.com/v1` (override with `SOARINGSPOT_BASE_URL`).

# Media type

Responses are **HAL+JSON** (`application/hal+json`) and include `_links` that
should be followed rather than hard-coding URIs. Task XML downloads use
`application/xml` (see [get_task_download_xml](/tools/get-task-download-xml.md)).

# Endpoints (as used)

| Purpose | Path |
|---------|------|
| Contests (list/search) | `/contests` |
| Contest classes | `/contests/{id}/classes` |
| Contest downloads | `/contests/{id}/downloads` |
| Contest winners | `/contests/{id}/winners` |
| Class | `/classes/{id}` (+ `/contestants`, `/results`, `/tasks`) |
| Contestant | `/contestants/{id}` |
| Tasks | `/tasks` (+ `/tasks/{id}`, `/points`, `/results`, `/download`, `/images`) |
| Flights | `/flights/{id}` |
| Locations | `/locations/{id}` |
| Images | `/images/{id}` |
| Server time | `/time` (returns `X-Server-Time` header) |

# Notes

* Clock skew beyond ±5 minutes is rejected — diagnose with
  [get_server_time](/tools/get-server-time.md).
* Flight upload (`POST /contests/{id}/flights`) exists in the API but is
  intentionally not wrapped by this server.

# Citations

[1] [SoaringSpot API docs](http://download.naviter.com/soaringspot/api/index.html)
[2] [ss_server.py](/ss_server.py)

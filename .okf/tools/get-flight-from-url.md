---
type: MCP Tool
title: get_flight_from_url
description: Fetch SoaringSpot flight/IGC data from a URL string, returning raw bytes and length.
tags: [mcp-tool, flights, igc]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Fetches flight data given a URL (e.g. the flight `_links` URL from
[get_task_results](/tools/get-task-results.md)). It strips everything up to and
including `flights/`, then calls the module's `_get_from_url`, which downloads the
raw bytes via `urllib` and guards against saving an auth-error JSON/HTML body as an
IGC file.

# Signature

`get_flight_from_url(url: str) -> dict`

* `url` — a flight URL string (the part after `flights/` is used).

# Returns

`{"data": <raw bytes>, "datalengh": <length>}`.

# Citations

[1] [ss_server.py — get_flight_from_url / _get_from_url](/ss_server.py)

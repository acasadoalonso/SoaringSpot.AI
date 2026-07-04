---
type: MCP Tool
title: get_flight
description: Get the IGC flight data and metadata for a SoaringSpot result.
tags: [mcp-tool, flights, igc]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Returns a flight's IGC data and metadata via `GET /flights/{id}`. The flight id is
a large integer taken from [get_task_results](/tools/get-task-results.md).

# Signature

`get_flight(id: int) -> dict`

* `id` — the flight id from task results.

# Known quirk

The implementation's parameter is named `int` (shadowing the builtin) and its
id-handling branch is awkward; treat it as "fetch flight by id". See
[ss_server](/modules/ss-server.md). To fetch by a raw API URL string instead, use
[get_flight_from_url](/tools/get-flight-from-url.md).

# Returns

A HAL+JSON flight object.

# Citations

[1] [ss_server.py — get_flight](/ss_server.py)

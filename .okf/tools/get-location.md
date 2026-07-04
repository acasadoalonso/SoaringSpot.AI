---
type: MCP Tool
title: get_location
description: Get the geographic location details of a SoaringSpot competition.
tags: [mcp-tool, locations]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Returns a location via `GET /locations/{id}` — coordinates and airfield name for a
competition venue. The location id is referenced from a contest.

# Signature

`get_location(id: int) -> dict`

* `id` — the location id.

# Returns

A HAL+JSON location object.

# Citations

[1] [ss_server.py — get_location](/ss_server.py)

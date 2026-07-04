---
type: MCP Tool
title: get_contestant
description: Get details of a specific SoaringSpot pilot/contestant.
tags: [mcp-tool, contestants]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Returns a pilot's details via `GET /contestants/{id}` (name, glider, registration,
nationality). Ids come from [get_class_contestants](/tools/get-class-contestants.md).

# Signature

`get_contestant(id: int) -> dict`

* `id` — the contestant id.

# Returns

A HAL+JSON contestant object.

# Citations

[1] [ss_server.py — get_contestant](/ss_server.py)

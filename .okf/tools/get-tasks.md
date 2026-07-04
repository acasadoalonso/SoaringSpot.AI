---
type: MCP Tool
title: get_tasks
description: Get SoaringSpot tasks matching filters, defaulting to today's tasks.
tags: [mcp-tool, tasks]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Returns tasks via `GET /tasks`, defaulting to today's tasks across competitions
when no filter is given. Useful for the current day's task.

# Signature

`get_tasks(date?, email?) -> dict`

* `date` — ISO date `YYYY-MM-DD` (defaults to today).
* `email` — filter by a pilot's registered email address.

# Returns

A HAL+JSON list of tasks. Drill into one with [get_task](/tools/get-task.md).

# Citations

[1] [ss_server.py — get_tasks](/ss_server.py)

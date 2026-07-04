---
type: MCP Tool
title: get_task_results
description: Get the daily results for a SoaringSpot task (speed, distance, points per pilot).
tags: [mcp-tool, tasks, results]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Returns the daily results for a task via `GET /tasks/{id}/results` — speed,
distance, and points per pilot, plus each result's **flight id** (a large integer)
to pass to [get_flight](/tools/get-flight.md).

# Signature

`get_task_results(id: int) -> dict`

* `id` — the task id.

# Returns

A HAL+JSON results object. For cumulative standings use
[get_class_results](/tools/get-class-results.md).

# Citations

[1] [ss_server.py — get_task_results](/ss_server.py)

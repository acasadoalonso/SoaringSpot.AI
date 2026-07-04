---
type: MCP Tool
title: get_class_results
description: Get the cumulative standings for a SoaringSpot competition class.
tags: [mcp-tool, classes, results, standings]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Returns the overall (cumulative-points) standings for a class via
`GET /classes/{id}/results`. For single-day scoring use
[get_task_results](/tools/get-task-results.md).

# Signature

`get_class_results(id: int) -> dict`

* `id` — the class id.

# Returns

A HAL+JSON standings object, ranked by total points.

# Citations

[1] [ss_server.py — get_class_results](/ss_server.py)

---
type: MCP Tool
title: get_task_points
description: Get the turnpoints that define a SoaringSpot task, with observation zones.
tags: [mcp-tool, tasks, turnpoints]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Returns the waypoints/turnpoints of a task via `GET /tasks/{id}/points`. Each point
includes its `type` (start/finish/point/takeoff/landing/marker), observation-zone
settings (`oz_type`, `radius1`, `radius2`, angles), and coordinates.

# Signature

`get_task_points(id: int) -> dict`

* `id` — the task id.

# Returns

A HAL+JSON list of task points. See the [data model](/domain/data-model.md).

# Citations

[1] [ss_server.py — get_task_points](/ss_server.py)

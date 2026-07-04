---
type: MCP Tool
title: get_class_tasks
description: List all scored tasks (competition days) for a SoaringSpot class.
tags: [mcp-tool, classes, tasks]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Lists a class's scored tasks via `GET /classes/{id}/tasks`. Drill into one with
[get_task](/tools/get-task.md).

# Signature

`get_class_tasks(id: int) -> dict`

* `id` — the class id.

# Returns

A HAL+JSON list of tasks (each with a task id and metadata). See the
[data model](/domain/data-model.md).

# Citations

[1] [ss_server.py — get_class_tasks](/ss_server.py)

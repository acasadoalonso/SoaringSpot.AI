---
type: MCP Tool
title: get_task
description: Get details of a specific SoaringSpot task (competition day).
tags: [mcp-tool, tasks]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Returns a task's details via `GET /tasks/{id}`: `task_type` (AAT, FAI triangle,
straight distance, …), `result_status` (preliminary/unofficial/official/
cancelled/practice), distance, and more. A **negative `task_number` means a
practice day**.

# Signature

`get_task(id: int) -> dict`

* `id` — the task id from [get_class_tasks](/tools/get-class-tasks.md).

# Returns

A HAL+JSON task object. Related: [get_task_points](/tools/get-task-points.md),
[get_task_results](/tools/get-task-results.md),
[get_task_download_xml](/tools/get-task-download-xml.md). See the
[data model](/domain/data-model.md).

# Citations

[1] [ss_server.py — get_task](/ss_server.py)

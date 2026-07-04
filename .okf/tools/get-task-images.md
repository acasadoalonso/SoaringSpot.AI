---
type: MCP Tool
title: get_task_images
description: Get the map images associated with a SoaringSpot task.
tags: [mcp-tool, tasks, images]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Lists a task's map images via `GET /tasks/{id}/images`. Fetch image metadata with
[get_image](/tools/get-image.md).

# Signature

`get_task_images(id: int) -> dict`

* `id` — the task id.

# Returns

A HAL+JSON list of image references.

# Citations

[1] [ss_server.py — get_task_images](/ss_server.py)

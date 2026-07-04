---
type: MCP Tool
title: get_image
description: Get metadata for a specific SoaringSpot task map image.
tags: [mcp-tool, images]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Returns metadata for an image via `GET /images/{id}`. Image ids come from
[get_task_images](/tools/get-task-images.md).

# Signature

`get_image(id: int) -> dict`

* `id` — the image id.

# Returns

A HAL+JSON image-metadata object.

# Citations

[1] [ss_server.py — get_image](/ss_server.py)

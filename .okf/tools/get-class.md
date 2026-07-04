---
type: MCP Tool
title: get_class
description: Get details of a specific SoaringSpot competition class.
tags: [mcp-tool, classes]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Returns a class's details via `GET /classes/{id}`, including category
(`glider` / `hang_glider` / `paraglider`) and type (`standard`, `15_meter`,
`18_meter`, `open`, `club`, `double_seater`, …).

# Signature

`get_class(id: int) -> dict`

* `id` — the class id from [get_contest_classes](/tools/get-contest-classes.md).

# Returns

A HAL+JSON class object. See the [data model](/domain/data-model.md).

# Citations

[1] [ss_server.py — get_class](/ss_server.py)

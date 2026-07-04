---
type: MCP Tool
title: get_contest_classes
description: List all glider classes in a SoaringSpot competition.
tags: [mcp-tool, contests, classes]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Lists the classes (Standard, 15m, 18m, Open, Club, Two-Seater, …) flown in a
competition via `GET /contests/{id}/classes`. Drill into each with
[get_class](/tools/get-class.md).

# Signature

`get_contest_classes(id: int) -> dict`

* `id` — the contest id.

# Returns

A HAL+JSON list of classes, each with an id, type, and category. See the
[data model](/domain/data-model.md).

# Citations

[1] [ss_server.py — get_contest_classes](/ss_server.py)

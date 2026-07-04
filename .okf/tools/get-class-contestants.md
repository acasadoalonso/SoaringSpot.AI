---
type: MCP Tool
title: get_class_contestants
description: List the pilots registered in a SoaringSpot competition class.
tags: [mcp-tool, classes, contestants]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Lists the contestants of a class via `GET /classes/{id}/contestants`. Look up an
individual with [get_contestant](/tools/get-contestant.md).

# Signature

`get_class_contestants(id: int) -> dict`

* `id` — the class id.

# Returns

A HAL+JSON list of contestants (pilot, glider, competition number, nationality).

# Citations

[1] [ss_server.py — get_class_contestants](/ss_server.py)

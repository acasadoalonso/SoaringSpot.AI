---
type: MCP Tool
title: get_contest_winners
description: Get the overall winners of a SoaringSpot competition.
tags: [mcp-tool, contests, results]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Returns the overall winners of a competition via `GET /contests/{id}/winners` —
typically the per-class final-day podiums.

# Signature

`get_contest_winners(id: int) -> dict`

* `id` — the contest id.

# Returns

A HAL+JSON winners object. For cumulative per-class standings use
[get_class_results](/tools/get-class-results.md).

# Citations

[1] [ss_server.py — get_contest_winners](/ss_server.py)

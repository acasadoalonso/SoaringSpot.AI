---
type: MCP Tool
title: get_contest
description: Get full details of a specific SoaringSpot competition.
tags: [mcp-tool, contests]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Returns a competition's full details (name, dates, location, category, classes).

# Signature

`get_contest(id: int) -> dict`

* `id` — the contest id from [list_contests](/tools/list-contests.md).

# Known quirk

The implementation currently fetches `/` rather than `/contests/{id}`; because the
[credentials](/domain/credentials.md) are competition-scoped, the API root resolves
to that competition, but this differs from the documented endpoint and is flagged
as a possible bug. See [ss_server](/modules/ss-server.md).

# Returns

A HAL+JSON contest object; follow `_links` to classes, winners, downloads.

# Citations

[1] [ss_server.py — get_contest](/ss_server.py)
[2] [MCP_SERVER.md — Notes](/MCP_SERVER.md)

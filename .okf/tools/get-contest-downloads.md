---
type: MCP Tool
title: get_contest_downloads
description: List airspace and waypoint file downloads for a SoaringSpot competition.
tags: [mcp-tool, contests, downloads]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Lists available airspace and waypoint files via `GET /contests/{id}/downloads`.
Formats include `airspace/cub`, `airspace/txt_openair`, `waypoint/cup`,
`waypoint/da4_lxnav`, `waypoint/gpx_garmin`, and more.

# Signature

`get_contest_downloads(id: int) -> dict`

* `id` — the contest id.

# Returns

A HAL+JSON list of download descriptors with links.

# Citations

[1] [ss_server.py — get_contest_downloads](/ss_server.py)

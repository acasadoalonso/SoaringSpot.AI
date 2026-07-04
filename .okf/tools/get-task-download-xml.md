---
type: MCP Tool
title: get_task_download_xml
description: Download a SoaringSpot task as XML for flight-navigation devices.
tags: [mcp-tool, tasks, xml, download]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Downloads a task as XML via `GET /tasks/{id}/download` (with an
`application/xml` Accept header — handled by `_get_xml` in
[ss_server](/modules/ss-server.md)). The format is used by navigation devices
(Oudie, XCSoar, LX9000, LK8000, iGlide, …) and includes waypoints, observation
zones, changelog notes, and scoring details.

# Signature

`get_task_download_xml(id: int) -> str`

* `id` — the task id.

# Returns

Raw XML text.

# Citations

[1] [ss_server.py — get_task_download_xml](/ss_server.py)

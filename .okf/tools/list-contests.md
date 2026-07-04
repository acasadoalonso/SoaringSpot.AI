---
type: MCP Tool
title: list_contests
description: Search and list SoaringSpot competitions with filters and paging.
tags: [mcp-tool, contests, search]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Lists or searches competitions via `GET /contests`. Returns the default list when
no filters are given. The entry point for most workflows; drill down with
[get_contest_classes](/tools/get-contest-classes.md).

# Signature

`list_contests(id?, name?, start?, end?, category?, country?, limit?, page?) -> dict`

* `id` — filter by competition id.
* `name` — partial-match competition name.
* `start` / `end` — date filters `YYYY-MM-DD`, optionally prefixed with `<,>,<=,>=`.
* `category` — `any | glider | hang_glider | paraglider`.
* `country` — 2-letter ISO code (e.g. `DE`, `PL`).
* `limit` / `page` — paging (defaults 20 / 1).

# Returns

A HAL+JSON dict of matching contests (follow `_links`). See the
[data model](/domain/data-model.md).

# Citations

[1] [ss_server.py — list_contests](/ss_server.py)

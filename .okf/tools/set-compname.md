---
type: MCP Tool
title: set_compname
description: Switch the active competition by loading its per-competition credentials from the SoaringSpot/ directory.
tags: [mcp-tool, utility, credentials]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Sets the active competition at runtime by reading its client id and secret from
`SoaringSpot/<compname>/clientid` and `.../secretkey`. Subsequent tool calls use
those [credentials](/domain/credentials.md). Returns an error dict if the
competition is not handled by this server.

# Signature

`set_compname(compname: str) -> dict`

* `compname` — the competition name (a subdirectory of `SoaringSpot/`).

# Returns

`{"Competition_name": <compname>, "comp_id": <first 4 chars of client id>}` on
success; otherwise a message dict (no name provided / not handled).

# See also

* [list_compnames](/tools/list-compnames.md), [get_credentials](/tools/get-credentials.md).

# Citations

[1] [ss_server.py — set_compname](/ss_server.py)

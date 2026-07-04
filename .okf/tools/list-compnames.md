---
type: MCP Tool
title: list_compnames
description: List the competitions this MCP server holds credentials for.
tags: [mcp-tool, utility, credentials]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Lists the competition subdirectories under `SoaringSpot/` — the competitions this
server can query. Pass one of these to [set_compname](/tools/set-compname.md).
See [credentials](/domain/credentials.md).

# Signature

`list_compnames() -> dict`

# Returns

`{"Competitons handled": [<paths>]}` — currently `24-fai-egc`, `egc2026`,
`jwgc2026`, `wgc2026`.

# Citations

[1] [ss_server.py — list_compnames](/ss_server.py)

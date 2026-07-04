---
type: MCP Tool
title: get_credentials
description: Report the currently loaded SoaringSpot client id and secret key.
tags: [mcp-tool, utility, credentials]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Returns the [credentials](/domain/credentials.md) currently loaded in the server.
Raises `RuntimeError` if none are set (use [set_compname](/tools/set-compname.md)
first).

# Signature

`get_credentials() -> dict`

# Returns

`{"clientid": <client_id>, "secretkey": <secret>}`.

# Citations

[1] [ss_server.py — get_credentials](/ss_server.py)

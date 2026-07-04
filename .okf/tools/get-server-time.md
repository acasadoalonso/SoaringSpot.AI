---
type: MCP Tool
title: get_server_time
description: Return the SoaringSpot server's current UTC time, for diagnosing HMAC clock skew.
tags: [mcp-tool, utility, auth, diagnostics]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

Reads the `X-Server-Time` header from the API's `/time` endpoint. Useful when
[HMAC authentication](/domain/authentication.md) fails — requests more than
±5 minutes off the server clock are rejected.

# Signature

`get_server_time() -> dict`

# Returns

`{"server_time": <ISO-UTC or null>}`.

# Citations

[1] [ss_server.py — get_server_time](/ss_server.py)

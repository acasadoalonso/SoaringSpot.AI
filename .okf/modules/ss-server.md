---
type: Python Module
title: ss_server
description: Single-file FastMCP server — HMAC-SHA256 auth, HAL+JSON HTTP helpers, and the 24 SoaringSpot tools.
resource: /ss_server.py
tags: [python, mcp, fastmcp, httpx, hmac]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

`ss_server.py` is the entire server. It has four parts:

1. **Configuration & credential loading** — reads `SOARINGSPOT_CLIENT_ID` /
   `SOARINGSPOT_SECRET` from the environment, or from files when
   `SOARINGSPOT_COMPNAME` is set. See [credentials](/domain/credentials.md).
2. **HMAC auth helpers** — `_make_nonce`, `_auth_header`, `_headers` build the
   per-request signed `Authorization` header. See [authentication](/domain/authentication.md).
3. **HTTP helpers** — `_get` (authenticated GET → HAL+JSON dict), `_get_xml` (raw
   XML), `_get_from_url` (raw flight/IGC bytes via `urllib`), and `_server_time`
   (reads the `X-Server-Time` header from `/time`). Requests go to the
   [SoaringSpot v1 API](/datasources/soaringspot-api.md).
4. **FastMCP tools** — 24 `@mcp.tool` functions; most are one-line `_get` calls to
   a `/contests`, `/classes`, `/tasks`, `/contestants`, `/flights`, `/locations`,
   or `/images` path. See the [tools index](/tools/index.md).

# CLI

`main()` parses `--transport {http,streamable-http,sse,stdio}`, `--host`, `--port`,
`--path` and calls `mcp.run(...)`. See the [service](/services/soaringspot-mcp-server.md).

# Known quirks

* `get_contest(id)` fetches `/` instead of `/contests/{id}` (see
  [get_contest](/tools/get-contest.md)).
* `get_flight` has a mislabeled `int` parameter and awkward id handling (see
  [get_flight](/tools/get-flight.md)).
* Uses the deprecated `datetime.utcnow()` when building the auth timestamp.

# Citations

[1] [ss_server.py](/ss_server.py)
[2] [MCP_SERVER.md](/MCP_SERVER.md)

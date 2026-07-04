---
type: MCP Server
title: SoaringSpot MCP Server
description: FastMCP server wrapping the SoaringSpot v1 REST API with HMAC-SHA256 auth, over HTTP, SSE, or stdio.
resource: http://0.0.0.0:9009/soaringspot
tags: [mcp, soaringspot, gliding, server, fastmcp]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

The SoaringSpot MCP Server gives an MCP client (Claude Code, Claude Desktop, any
MCP client) authenticated access to **SoaringSpot** gliding-competition data:
contests, classes, tasks, turnpoints, results, standings, flights, locations, and
images. SoaringSpot is Naviter's platform and the authoritative archive for
gliding championships (run under the [FAI Sporting Code Annex A](/domain/data-model.md)).

It is a single-file server — [ss_server](/modules/ss-server.md) — that signs every
request to the [SoaringSpot v1 API](/datasources/soaringspot-api.md) with
[HMAC-SHA256](/domain/authentication.md) using [per-competition credentials](/domain/credentials.md).

# Transports & endpoint

Selected with `--transport`; HTTP is the default.

| Transport | Notes |
|-----------|-------|
| `http` / `streamable-http` | default; `--host`/`--port`/`--path` configurable |
| `sse` | server-sent events |
| `stdio` | for Claude Desktop |

Defaults are `127.0.0.1:8000/mcp`. The provided `runMCP.sh` launches it on
`0.0.0.0:9009/soaringspot`, which is also the Docker mapping.

# Environment variables

| Variable | Purpose |
|----------|---------|
| `SOARINGSPOT_CLIENT_ID` | competition client id (see [credentials](/domain/credentials.md)) |
| `SOARINGSPOT_SECRET` | competition secret key |
| `SOARINGSPOT_BASE_URL` | override API base (default `http://api.soaringspot.com/v1`) |
| `SOARINGSPOT_COMPNAME` | competition name; enables file-based credential loading |

# Dependencies

`fastmcp >= 3.0`, `httpx`; Python 3.11+. Install with `pip install fastmcp httpx`.

# Deployment

| Method | Command |
|--------|---------|
| Direct (HTTP :8000) | `python ss_server.py` |
| Direct (:9009, backgrounded) | `./runMCP.sh` |
| Claude Desktop (stdio) | `python ss_server.py --transport stdio` |
| Docker build | `make build` |
| Docker run (:9009, mounts `SoaringSpot/`) | `make exec` |
| Docker stop/remove | `make clean` |

The Dockerfile uses a `python:3.12-slim` base and `make exec` bind-mounts the
`SoaringSpot/` [credentials directory](/domain/credentials.md) into the container.

# Tools

The server exposes 24 tools — see the [tools index](/tools/index.md). Typical
traversal: [list_contests](/tools/list-contests.md) →
[get_contest_classes](/tools/get-contest-classes.md) →
[get_class_results](/tools/get-class-results.md) /
[get_class_tasks](/tools/get-class-tasks.md) →
[get_task_results](/tools/get-task-results.md).

# Notes

* Responses are **HAL+JSON** (`application/hal+json`); follow `_links` rather than
  hard-coding URIs.
* Flight upload (`POST /contests/{id}/flights`) is intentionally omitted — it needs
  `multipart/form-data` and is handled by scoring software (e.g. SeeYou Competition).

# Citations

[1] [README.md](/README.md)
[2] [MCP_SERVER.md](/MCP_SERVER.md)
[3] [CLAUDE.md](/CLAUDE.md)

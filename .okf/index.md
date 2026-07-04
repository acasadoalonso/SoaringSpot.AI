---
okf_version: "0.1"
---

# SoaringSpot MCP Server — Knowledge Bundle

Knowledge for the **SoaringSpot MCP Server**: a [Model Context Protocol](https://modelcontextprotocol.io)
server (FastMCP) that wraps the [SoaringSpot v1 REST API](http://download.naviter.com/soaringspot/api/index.html)
— Naviter's gliding-competition platform — with HMAC-SHA256 authentication. Start
here, then follow links into the concepts relevant to your task.

# Services

* [SoaringSpot MCP Server](/services/soaringspot-mcp-server.md) - the deployable MCP server: transports, endpoint, environment, and deployment.

# Modules

* [ss_server](/modules/ss-server.md) - the single-file FastMCP server: HMAC auth, HAL+JSON HTTP helpers, and all 24 tools.

# Tools

* [Tools index](/tools/index.md) - the 24 MCP tools, grouped by area.

# Data sources

* [SoaringSpot v1 API](/datasources/soaringspot-api.md) - upstream HAL+JSON REST API for contests, classes, tasks, and results.

# Domain

* [Data model](/domain/data-model.md) - the contest → class → task → results hierarchy.
* [Authentication](/domain/authentication.md) - the per-request HMAC-SHA256 signing scheme.
* [Credentials](/domain/credentials.md) - per-competition client id / secret and how the server loads them.

# Components

* [Bundled agent skills](/components/agent-skills.md) - `skills/` — download-igc and check-club-handicaps.
* [Utility scripts](/components/utils.md) - `utils/` — team-cup, IGC checks, PDF/report generators.
* [Scoring formulas](/components/scoring-formulas.md) - `formulas/` — reference material on SGP/IGC scoring.
* [Generated reports](/components/reports.md) - `reports/` — produced analyses (team cup, verifications, overviews).

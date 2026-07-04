---
type: Reference
title: Per-competition credentials
description: SoaringSpot API credentials are issued per competition; how ss_server loads them from env or the SoaringSpot/ directory.
tags: [domain, credentials, config, security]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

SoaringSpot API credentials (a client id and secret) are generated in a single
competition's admin panel (**Edit Competition → API Keys**) and are **valid only
for that one competition** — they are not universal keys. The client id is even
prefixed with the contest id (e.g. `5249_…` for WGC 2026). Querying a different
competition requires that competition's own credentials. Used by
[authentication](/domain/authentication.md).

# Loading order

1. From environment: `SOARINGSPOT_CLIENT_ID` and `SOARINGSPOT_SECRET`.
2. If those are unset and `SOARINGSPOT_COMPNAME` is set, from files:
   * `SoaringSpot/<compname>/clientid`
   * `SoaringSpot/<compname>/secretkey`

The [set_compname](/tools/set-compname.md) tool switches the active competition at
runtime by reading these files; [get_credentials](/tools/get-credentials.md)
reports the loaded pair, and [list_compnames](/tools/list-compnames.md) lists the
competitions this server holds credentials for.

# Handled competitions

The `SoaringSpot/` directory (a git-ignored, secret-bearing folder, bind-mounted
into the Docker container) currently holds credentials for: `24-fai-egc`,
`egc2026`, `jwgc2026`, `wgc2026`.

> The credential files themselves are secrets and are **not** part of this bundle
> or the git repository.

# Citations

[1] [README.md — Credentials](/README.md)
[2] [CLAUDE.md — Credentials are per-competition](/CLAUDE.md)
[3] [ss_server.py — set_compname](/ss_server.py)

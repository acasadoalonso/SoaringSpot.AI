---
type: Agent Skill
title: Bundled agent skills
description: Claude agent skills shipped in the repo's skills/ directory.
resource: /skills
tags: [skills, agent, tooling]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

The repository ships two agent skills under `skills/`, each with a `SKILL.md` and a
Python helper. They build on the same SoaringSpot data the
[MCP server](/services/soaringspot-mcp-server.md) exposes.

# Skills

| Skill | Files | Purpose |
|-------|-------|---------|
| `download-igc` | `skills/download-igc/SKILL.md`, `download_igc.py` | Download pilot IGC flight logs (see [get_flight](/tools/get-flight.md)). |
| `check-club-handicaps` | `skills/check-club-handicaps/SKILL.md`, `check_handicaps.py` | Check club-class handicaps (see [scoring formulas](/components/scoring-formulas.md)). |

# Citations

[1] [skills/download-igc/SKILL.md](/skills/download-igc/SKILL.md)
[2] [skills/check-club-handicaps/SKILL.md](/skills/check-club-handicaps/SKILL.md)

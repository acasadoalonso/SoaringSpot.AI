---
type: Data Schema
title: SoaringSpot data model
description: The contest → class → task → results hierarchy that structures SoaringSpot data.
tags: [domain, schema, hierarchy]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

SoaringSpot is the single source of truth for gliding championships. Its data is
hierarchical; the [tools](/tools/index.md) mirror this structure. World and
Continental championships are run under the **FAI Sporting Code Annex A** (SC3A),
which defines classes, eligibility, task setting, and scoring — see the
[scoring formulas](/components/scoring-formulas.md).

# Hierarchy

```
Contest (competition event)
 └── Class (category: Club, Standard, 15m, 18m, Open, Two-Seater, …)
      ├── Contestants (pilots)
      ├── Tasks (daily competition days)
      │    ├── Points (turnpoints / observation zones)
      │    ├── Results (daily scoring per pilot)
      │    ├── Images (map images)
      │    └── Download (task XML for nav devices)
      └── Results (cumulative class standings)
 └── Winners (overall champions)
```

# Entities

| Entity | Key fields | Tool |
|--------|-----------|------|
| Contest | name, dates, location, category, classes | [get_contest](/tools/get-contest.md) |
| Class | category (glider/hang_glider/paraglider), type (standard/15_meter/18_meter/open/club/double_seater/…) | [get_class](/tools/get-class.md) |
| Contestant | name, glider, competition number, nationality | [get_contestant](/tools/get-contestant.md) |
| Task | task_type (AAT, FAI triangle, straight distance…), result_status, distance; negative task_number = practice day | [get_task](/tools/get-task.md) |
| Task point | type (start/finish/point/takeoff/landing/marker), oz_type, radius1/radius2, angles, coords | [get_task-points](/tools/get-task-points.md) |
| Task result | speed, distance, points per pilot; flight id | [get_task_results](/tools/get-task-results.md) |
| Flight | IGC data and metadata (large integer id) | [get_flight](/tools/get-flight.md) |

# Task result status

`preliminary` · `unofficial` · `official` · `cancelled` · `practice`.

# Citations

[1] [CLAUDE.md — data hierarchy](/CLAUDE.md)
[2] [MCP_SERVER.md — data model](/MCP_SERVER.md)
[3] [SC3A 2025a (FAI rules)](https://www.fai.org/sites/default/files/document/file/SC3A_2025a.pdf)

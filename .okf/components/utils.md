---
type: Reference
title: Utility scripts
description: Python helper scripts in the repo's utils/ directory for scoring, IGC checks, and report generation.
resource: /utils
tags: [reference, scripts, tooling, reports]
timestamp: 2026-07-04T00:00:00Z
---

# Overview

The `utils/` directory holds standalone Python helpers that post-process
SoaringSpot data (retrieved via the [MCP server](/services/soaringspot-mcp-server.md))
into scores, verifications, and documents under
[reports/](/components/reports.md). Check these before writing new ones.

# Scripts

| Script | Purpose |
|--------|---------|
| `compute_teamcup.py` | Aggregate per-task points into FAI Team Cup standings. |
| `check_igc_files.py` | Check IGC files for conformance. |
| `parse_igc_pullups.py` | Parse pull-up manoeuvres from IGC traces. |
| `verify_18m_task10.py` | Re-verify a specific task's scoring. |
| `make_pdf.py` | Generate a PDF report. |
| `make_kronfeld_pdf.py` | Generate the Robert Kronfeld Challenge Cup PDF. |
| `make_kronfeld_pdf_from_docx.py` | Build the Kronfeld PDF from a DOCX source. |

See the related [scoring formulas](/components/scoring-formulas.md).

# Citations

[1] [utils/compute_teamcup.py](/utils/compute_teamcup.py)

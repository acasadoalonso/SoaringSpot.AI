# IGC File Validation Rules

*Extracted from `IGCTASK_AL10_14.bas` — Tim Newport-Peace's "IGC File Analyser" (BBC BASIC / BB4W), validating against IGC Flight Recorder Specification (FAI/IGC), level "AL10".*

This program reads an IGC file record-by-record (already split into `IGCfile.RecordStructure$()`) and applies a large set of structural, cross-reference, and plausibility checks. Below is the rule set reorganized by topic, with the Spec section each check cites (as found in the source, e.g. "A3.1", "A4.1.3").

---

## 1. Overall Record-Type Validation

- **Valid first characters**: only `A B C D E F G H I J K L M N` are legal as the first character of a record. Anything else (including control characters `< &21`) is flagged as an invalid record type, and repeated runs of the same bad character are counted and reported.
- **Wildcard (`?`) check**: a `?` should never appear in `A, D, E, F, H, I, J, M` records (flagged as "odd, needs investigation") or in `B, C, K, N` records (flagged as a hard error — "Unavailable/Invalid data ... not allowed").
- **Character set check** (Spec A6): every record (except after the last `G`-record) is scanned for disallowed characters (`$ * ! \ ^ ~` or any control character < `0x20`). Presence of a control character below the C-record/H-record separator is treated as a **fatal, unrecoverable error** ("probably corruption during transfer").

## 2. A-Record (Recorder ID)

*(Spec A3.1)*

- Exactly **one** A-record must exist, and it must be the **first record** in the file.
- The manufacturer/serial-number field is parsed for length:
  - 6 characters → "long" (new-format) serial ID — OK.
  - 3 characters → "short" (legacy) serial ID — **flagged as an error**, since new recorders must use a 6-character S/ID.
  - Any other length → "badly formed S/ID" error.
- If the manufacturer 3-letter code starts with `X`, the recorder is **not FAI-approved** — flagged as an error.
- If a comment/flight-number field follows the serial number:
  - An **underscore (`_`)** used as the separator before the comment is an error (must be hyphen `-`).
  - Missing or incorrect separator character before the comment is an error.

## 3. H-Records (Header)

*(Spec A3.2.4)*

- At least one H-record must exist; **zero H-records is a hard error**.
- H-records must be **contiguous** — non-contiguous H-records (i.e., interrupted by another record type and then resuming) are an error.
- **Mandatory H-record subtypes** (must all be present): `DTE, PLT, CM2, GTY, GID, DTM, RFW, RHW, FTY, GPS, PRS, FRS`. Any missing one is reported by name.
- **Unrecognised H-record codes** (not in the mandatory list nor the known optional list `ATS, BEI, CCL, CID, CLB, DB1, DB2, GAL, GLO, MOP, OOI, SIU, TZN`) are flagged.
- **Duplicate H-records** (same 3-letter subtype appearing twice) are flagged.
- **HFDTE (date) record**:
  - Must contain the literal word `DATE:` — its absence is an error.
  - The 6-digit date is decoded and validated (day/month/year ranges, non-numeric characters) — invalid dates are flagged.
- **HFDTM (datum) record**:
  - Should reference `WGS84` (by name); a code of `100` without the literal "WGS84" text is only a comment/suggestion (post-AL4 recommendation).
  - Any other datum value is an error — "Incorrect Geodetic Datum" (Spec 3.1 / A8).
- **HFFTY (Flight Recorder Type) record**:
  - Should end with the string `IGC` (else only a comment).
  - Must contain exactly **one comma** separating manufacturer name and model name; zero commas is an error, more than one is only noted.
  - A comma must not be the first or last character of the field.

## 4. I-Record (Extension definitions for B-records)

*(Spec A3.3 / A4.1.3 / A7)*

- Exactly **one** I-record is required.
  - Zero I-records → error ("No I-record Detected").
  - More than one → error, and subsequent B-record analysis is noted as unreliable.
- Mandatory extension codes that must appear somewhere in the I-record: `FXA`, `ENL`, `SIU`.
- **Length check**: the I-record's declared item count must match its actual character length (`I% * 7 + 3` characters).
- **Column-pointer consistency**:
  - The first start pointer must equal **36** (i.e., right after the fixed 35-character B-record fields).
  - Each subsequent start pointer must be exactly **one more** than the previous end pointer (no gaps, no overlaps, start ≤ end).
- Each 3-letter code (TLC) declared in the I-record is checked against the list of **known I-record TLCs** (`ACX/ACY/ACZ, ANX/ANY/ANZ, AOP, AOR, ENL, LAD, LOD, MOP, SIU, ...`); unknown TLCs are flagged (Spec A7 table).
- If `ENL` and/or `MOP` extensions are declared, their values across all B-records are scanned:
  - **All-zero ENL/MOP throughout the file** → error ("possibly faulty hardware", Spec 5.3.1 / 5.4.9).
  - Minimum ENL/MOP value below a threshold (default 10) → error, with the first occurrence time reported.
- If no `MOP` TLC is present at all, this is reported as a comment (not an error).

## 5. J-Record (Extension definitions for K-records)

*(Spec A3.4 / A7)*

- **Exactly one** J-record is allowed.
  - Zero J-records → no K-record content is checked.
  - More than one → error ("There are N J-records and there must only be One").
- Each declared TLC is checked against the known J-record TLC list (`AOA, COT, CUR, CU1, CU2, DAE, DAN, EGT, FLE, FFL, FXA, GSP, HDM, HDT, HUM, IAS, JPT, LEB, LE1, LE2, MOT, NET, MXR, OAT, RAI, REX, RPM, TAS, TDS, TRT, VAR, VOL, VAT, VO1, VO2, VXA, WDI, WSP, WVE, X`). Unknown TLCs are flagged.
- Note: Any TLC permitted in I-records may also be present in J-records.
  'X` is Xnn where n is any valid character

## 6. K-Record (Additional periodic data)

*(implied by J-record's column layout)*

- Only validated if exactly one J-record was found.
- **Length check**: each K-record's actual length must match the maximum end-pointer declared by the J-record.
- **Content check**: every character after the timestamp field must be numeric (`0`–`9`); a non-numeric character is an error.

## 7. M-Record (Comments / additional data)

*(Spec A3.7)*

- **Exactly one** M-record is allowed; more than one is an error ("There are N M-records and there must only be One"), though contents are still parsed.
- Declared TLCs are checked against the known list `HRT, OXY`; unknown ones are flagged.

## 8. C-Records (Task/Declaration)

*(Spec A3.5)*

- If no C-records exist at all, this is only reported as a comment (declarations are optional for many purposes).
- If present:
  - **Declaration date** (from the first C-record) must not be **after** the flight date (from HFDTE) — else error.
  - **Declaration time** must be non-zero/decodable — a zero/unknown time is an error.
  - **Flight date embedded in the C-record** (if present) must match the HFDTE flight date — mismatch is an error.
  - The declared **waypoint count** determines the expected total number of C-records: `5 + waypoints` (Take-off, Start, up to N turnpoints, Finish, Landing). A mismatch in the actual count is an error.
  - Take-off/Start/turnpoint/Finish/Landing coordinates are decoded and displayed for review.

## 9. L-Records (Logbook / manufacturer-specific comments)

*(Spec A4.5.5)*

- Each L-record's manufacturer-code prefix (characters 2–4, immediately after `L`) must match either the **file's own manufacturer ID** (from the A-record) or one of the known generic prefixes: `PLT, OOI, PFC, SOF, FLA, SEE, CU:`.
- Non-matching prefixes are flagged as "L-record with invalid ID", up to a configurable maximum number of reported errors (default 20) to avoid flooding the report.
- By default, scanning for L-records stops once the first G-record (digital signature) is reached — L-records normally appear before the security records.

## 10. E-Records (Pilot Event Markers)

*(Spec A4.2)*
- E-records are EVENT records and not limited to PILOT EVENT MARKERS, they can include Blind Flying Events etc.
- Each E-record's 3-letter event code (chars 8–10) is checked against a known list: `ATS, BFI, CGD, FIN, FLP, GSP, LOV, MAC, OA1, OA2, OA3, ONT, PEV, STA, TPC, TRT, UND`. Unknown codes are flagged.
- The record **immediately following** an E-record must be a **B-record**, and its timestamp must **match** the E-record's timestamp exactly. Either mismatch is an error.
- **PEV (Pilot Event)** specifically triggers a check that the recorder switches to fast (higher-rate) fixing afterward:
  - A minimum number of B-record fixes (default 30) must occur within a time window equal to that same count of seconds after the PEV; if the elapsed time exceeds the expected fix count, "Not enough Fast Fixes after PEV" is flagged (Spec §3.6 "Fix Data").
- **BFI (Blind-Flying-Instrument) events** are checked separately:
  - The first BFI-flagged E-record must coincide with the **very first valid B-record** in the file; if not, this is an error.

## 11. B-Records (Fix data)

*(Spec A4.1 / A4.1.3)*

- **Length**: each B-record must be the expected fixed length — 35 characters if no I-record extensions are declared, or the length implied by the I-record's last end-pointer otherwise. Wrong length is an error (reporting is capped, default 20 occurrences, to avoid flooding).
- **Field content check** (ignoring any record containing an intentional wildcard):
  - Character 15 (N/S) must be `N` or `S`.
  - Character 24 (E/W) must be `E` or `W`.
  - Character 25 (fix validity) must be `A` (valid) or `V` (not valid).
  - All other positional fields expected to be numeric must contain digits (a leading `-` is allowed for negative altitude).
  - Any violation is reported as "Error in Contents of B-record" at the given timestamp.
- **GPS altitude vs. Fix-Valid flag** (Spec A4.1.3, "GNSS Altitude" table):
  - If Fix Valid = `A`: altitude of exactly zero is unusual but not an error — only a comment.
  - If Fix Valid = `V` (invalid fix): GPS altitude should be **zero**; a non-zero altitude with an invalid-fix flag is an error.
  - Any other character in the fix-valid position is an error ("incorrect Fix_Invalid flag").
  - The maximum recorded FXA (GPS altitude) value while Fix Valid, and the time/frequency it occurred, is reported as a summary comment.
  - FXA is Fix Accuracy, not GPS Altitude (See Spec. A7 table).
- **B-records must not appear after the G-record(s)** (the security/signature block) — if they do, it's flagged as an error.
Note: When the Fix Valid flag is V, FXA should be 999.
## 12. Sequence / Timing Checks

- **Chronological order**: each B/E record's decoded time must not be **earlier** than the previous one — an earlier timestamp is an "Out of Sequence Error", with the offending records printed for context.
- **Duplicate timestamps**: two consecutive valid-fix B-records with the identical time (and differing from the "oldest" reference time) are flagged as "Duplicate Time(s)".
- **F-records (satellite constellation records)**:
  - Zero F-records in the whole file → error, since regular F-records are mandatory (Spec A4.3).
  - Exactly one F-record → flagged as suspicious ("doesn't seem Right").
  - The maximum interval between consecutive F-records is tracked; exceeding a configurable threshold (default 5 minutes) is reported (each instance, then summarized as a count of violations), citing Spec A4.3.
- **Gaps in B-record fixing** (missing fixes):
  - The nominal fix interval is estimated from total B-record count vs. elapsed time.
  - Up to the first PEV if present (If the default is not 1 second, string of 30 1 second fixes could skew results, which is rounded to nearest second).
  - If the computed interval exceeds 60 seconds, it's treated as unreliable/uncalculated (only a comment).
  - Otherwise, any gap between consecutive B-records **larger than** the nominal interval plus a small tolerance (default 1 second) is reported individually, with a running count of "Gaps in B-records found."

## 13. GPS Spoof / Jamming Detection

- Groundspeed between consecutive valid (`A`-flagged) B-record fixes is computed (via geodesic/Vincenty distance ÷ time).Note: IGC Sphere can be used instead of Vincenty.
- Any computed speed exceeding a configurable maximum (default 300 kt) is reported as a "Recorded N Knots" comment.
- Isolated single/few such events (1–4) are attributed to flight-recorder clock tolerance.
- **Clusters** of high-speed events (5+) trigger an explicit warning that this "may be due to GPS Jamming/Spoofing," and that other analysis results in the file "may be compromised."

## 14. End-of-Run Summary Checks

- Counts and reports totals of: unrecognised TLCs found in I-, J-, and M-records.
- Confirms presence/absence of `MOP` in the I-record extension list.
- Reports whether any out-of-sequence errors, duplicate-time errors, or F-record interval violations occurred (or explicitly states "None found").
- Final tally of `UserError%` (total error count) determines the overall pass/fail summary message.

---

### Spec Sections Referenced in the Source
| Section | Topic |
|---|---|
| 3.1 | Earth Model / Datum |
| 3.6 | Fix Data (PEV fast-fixing) |
| 5.3.1 | ENL (Engine Noise Level) |
| 5.4.9 | MOP (Mean Output Power?) |
| A3.1 | A-Record |
| A3.2.4 | Required H-Records |
| A3.3 | I-Record |
| A3.4 | J-Records |
| A3.5 | C-Records |
| A3.7 | M-Records |
| A4.1 / A4.1.3 | B-Records / GNSS Altitude |
| A4.2 | E-Record Events |
| A4.3 | F-Records |
| A4.5.5 | L-Records |
| A6 | Valid Characters |
| A7 | TLC (Three-Letter-Code) Table |
| A8 | Datum |

---

*Note: this document reflects only the checks implemented in this specific analyser build (AL10). It is a practical/programmatic interpretation of the IGC Spec, not the Spec itself — some thresholds (ENL minimum, max speed, F-record interval, gap tolerance, etc.) are configurable constants in the tool rather than hard Spec values.*

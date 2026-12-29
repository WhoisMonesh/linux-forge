# [Change Request] DR Game-Day Checklist: etl (gameday)

Production change ticket **CR-5143** requires bringing **`DR Game-Day Checklist: etl (gameday)`** back into baseline compliance.

- **Target config:** `/opt/sre/gameday/etl.md`
- **Required state:** Must enforce **`Game Day: etl`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/gameday/etl.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

# [Change Request] DR Game-Day Checklist: core (gameday)

Production change ticket **CR-3532** requires bringing **`DR Game-Day Checklist: core (gameday)`** back into baseline compliance.

- **Target config:** `/opt/sre/gameday/core.md`
- **Required state:** Must enforce **`Game Day: core`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/gameday/core.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

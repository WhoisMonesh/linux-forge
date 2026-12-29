# [Change Request] DR Game-Day Checklist: ing (gameday)

Production change ticket **CR-4165** requires bringing **`DR Game-Day Checklist: ing (gameday)`** back into baseline compliance.

- **Target config:** `/opt/sre/gameday/ing.md`
- **Required state:** Must enforce **`Game Day: ing`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/gameday/ing.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

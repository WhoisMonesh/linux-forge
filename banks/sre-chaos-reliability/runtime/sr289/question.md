# [Change Request] DR Game-Day Checklist: fw (gameday)

Production change ticket **CR-1268** requires bringing **`DR Game-Day Checklist: fw (gameday)`** back into baseline compliance.

- **Target config:** `/opt/sre/gameday/fw.md`
- **Required state:** Must enforce **`Game Day: fw`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/gameday/fw.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

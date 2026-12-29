# [Change Request] DR Game-Day Checklist: key (gameday)

Production change ticket **CR-4125** requires bringing **`DR Game-Day Checklist: key (gameday)`** back into baseline compliance.

- **Target config:** `/opt/sre/gameday/key.md`
- **Required state:** Must enforce **`Game Day: key`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/gameday/key.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

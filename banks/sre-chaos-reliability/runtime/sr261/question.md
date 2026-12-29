# [Change Request] DR Game-Day Checklist: boot (gameday)

Production change ticket **CR-8350** requires bringing **`DR Game-Day Checklist: boot (gameday)`** back into baseline compliance.

- **Target config:** `/opt/sre/gameday/boot.md`
- **Required state:** Must enforce **`Game Day: boot`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/gameday/boot.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

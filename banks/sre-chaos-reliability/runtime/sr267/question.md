# [Change Request] DR Game-Day Checklist: cert (gameday)

Production change ticket **CR-4125** requires bringing **`DR Game-Day Checklist: cert (gameday)`** back into baseline compliance.

- **Target config:** `/opt/sre/gameday/cert.md`
- **Required state:** Must enforce **`Game Day: cert`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/gameday/cert.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

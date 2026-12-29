# [Change Request] DR Game-Day Checklist: auth (gameday)

Production change ticket **CR-9836** requires bringing **`DR Game-Day Checklist: auth (gameday)`** back into baseline compliance.

- **Target config:** `/opt/sre/gameday/auth.md`
- **Required state:** Must enforce **`Game Day: auth`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/gameday/auth.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

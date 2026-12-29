# [Change Request] DR Game-Day Checklist: crm (gameday)

Production change ticket **CR-7200** requires bringing **`DR Game-Day Checklist: crm (gameday)`** back into baseline compliance.

- **Target config:** `/opt/sre/gameday/crm.md`
- **Required state:** Must enforce **`Game Day: crm`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/gameday/crm.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

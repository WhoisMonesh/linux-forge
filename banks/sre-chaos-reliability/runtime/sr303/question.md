# [Change Request] DR Game-Day Checklist: job (gameday)

Production change ticket **CR-2262** requires bringing **`DR Game-Day Checklist: job (gameday)`** back into baseline compliance.

- **Target config:** `/opt/sre/gameday/job.md`
- **Required state:** Must enforce **`Game Day: job`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/gameday/job.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

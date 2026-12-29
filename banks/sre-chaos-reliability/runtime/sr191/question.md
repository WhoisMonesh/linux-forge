# [Change Request] On-Call Incident Runbook: app (runbook)

Production change ticket **CR-2794** requires bringing **`On-Call Incident Runbook: app (runbook)`** back into baseline compliance.

- **Target config:** `/opt/sre/runbooks/app.md`
- **Required state:** Must enforce **`Runbook: app`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/runbooks/app.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

# [Change Request] On-Call Incident Runbook: docs (runbook)

Production change ticket **CR-1327** requires bringing **`On-Call Incident Runbook: docs (runbook)`** back into baseline compliance.

- **Target config:** `/opt/sre/runbooks/docs.md`
- **Required state:** Must enforce **`Runbook: docs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/runbooks/docs.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

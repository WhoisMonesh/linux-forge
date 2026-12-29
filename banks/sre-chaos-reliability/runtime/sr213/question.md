# [Change Request] On-Call Incident Runbook: data (runbook)

Production change ticket **CR-3090** requires bringing **`On-Call Incident Runbook: data (runbook)`** back into baseline compliance.

- **Target config:** `/opt/sre/runbooks/data.md`
- **Required state:** Must enforce **`Runbook: data`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/runbooks/data.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

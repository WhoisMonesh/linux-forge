# [Change Request] On-Call Incident Runbook: job (runbook)

Production change ticket **CR-9497** requires bringing **`On-Call Incident Runbook: job (runbook)`** back into baseline compliance.

- **Target config:** `/opt/sre/runbooks/job.md`
- **Required state:** Must enforce **`Runbook: job`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/runbooks/job.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

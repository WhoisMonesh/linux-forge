# [Change Request] On-Call Incident Runbook: api (runbook)

Production change ticket **CR-6038** requires bringing **`On-Call Incident Runbook: api (runbook)`** back into baseline compliance.

- **Target config:** `/opt/sre/runbooks/api.md`
- **Required state:** Must enforce **`Runbook: api`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/runbooks/api.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

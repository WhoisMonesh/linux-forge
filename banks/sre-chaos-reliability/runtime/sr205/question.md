# [Change Request] On-Call Incident Runbook: cert (runbook)

Production change ticket **CR-6501** requires bringing **`On-Call Incident Runbook: cert (runbook)`** back into baseline compliance.

- **Target config:** `/opt/sre/runbooks/cert.md`
- **Required state:** Must enforce **`Runbook: cert`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/runbooks/cert.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

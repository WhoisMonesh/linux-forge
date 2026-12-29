# [Change Request] On-Call Incident Runbook: bill (runbook)

Production change ticket **CR-7568** requires bringing **`On-Call Incident Runbook: bill (runbook)`** back into baseline compliance.

- **Target config:** `/opt/sre/runbooks/bill.md`
- **Required state:** Must enforce **`Runbook: bill`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/runbooks/bill.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

# [Change Request] On-Call Incident Runbook: inv (runbook)

Production change ticket **CR-9404** requires bringing **`On-Call Incident Runbook: inv (runbook)`** back into baseline compliance.

- **Target config:** `/opt/sre/runbooks/inv.md`
- **Required state:** Must enforce **`Runbook: inv`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/runbooks/inv.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

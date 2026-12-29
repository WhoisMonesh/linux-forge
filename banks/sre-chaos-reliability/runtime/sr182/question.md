# [Change Request] Error Budget Policy: log (slo)

Production change ticket **CR-7971** requires bringing **`Error Budget Policy: log (slo)`** back into baseline compliance.

- **Target config:** `/opt/sre/budgets/log.yaml`
- **Required state:** Must enforce **`service: log`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/budgets/log.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

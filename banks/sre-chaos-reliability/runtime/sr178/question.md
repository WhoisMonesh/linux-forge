# [Change Request] Error Budget Policy: inv (slo)

Production change ticket **CR-7960** requires bringing **`Error Budget Policy: inv (slo)`** back into baseline compliance.

- **Target config:** `/opt/sre/budgets/inv.yaml`
- **Required state:** Must enforce **`service: inv`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/budgets/inv.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

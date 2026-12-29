# [Change Request] Error Budget Policy: flag (slo)

Production change ticket **CR-5586** requires bringing **`Error Budget Policy: flag (slo)`** back into baseline compliance.

- **Target config:** `/opt/sre/budgets/flag.yaml`
- **Required state:** Must enforce **`service: flag`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/budgets/flag.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

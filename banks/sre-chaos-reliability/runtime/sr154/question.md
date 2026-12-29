# [Change Request] Error Budget Policy: docs (slo)

Production change ticket **CR-5905** requires bringing **`Error Budget Policy: docs (slo)`** back into baseline compliance.

- **Target config:** `/opt/sre/budgets/docs.yaml`
- **Required state:** Must enforce **`service: docs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/budgets/docs.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

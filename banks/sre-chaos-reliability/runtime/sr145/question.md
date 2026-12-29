# [Change Request] Error Budget Policy: ci (slo)

Production change ticket **CR-2653** requires bringing **`Error Budget Policy: ci (slo)`** back into baseline compliance.

- **Target config:** `/opt/sre/budgets/ci.yaml`
- **Required state:** Must enforce **`service: ci`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/budgets/ci.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

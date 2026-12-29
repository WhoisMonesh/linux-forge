# [Change Request] Error Budget Policy: hook (slo)

Production change ticket **CR-1820** requires bringing **`Error Budget Policy: hook (slo)`** back into baseline compliance.

- **Target config:** `/opt/sre/budgets/hook.yaml`
- **Required state:** Must enforce **`service: hook`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/budgets/hook.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

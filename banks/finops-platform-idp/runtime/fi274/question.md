# [Change Request] FinOps Budget Policy: cron (finops)

Production change ticket **CR-5079** requires bringing **`FinOps Budget Policy: cron (finops)`** back into baseline compliance.

- **Target config:** `/opt/idp/finops/cron.yaml`
- **Required state:** Must enforce **`team: cron`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/finops/cron.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

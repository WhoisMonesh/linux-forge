# [Change Request] Loki Log Shipper Pipeline: cron-runs

Production change ticket **CR-4024** requires bringing **`Loki Log Shipper Pipeline: cron-runs`** back into baseline compliance.

- **Target config:** `/opt/logging/cron-runs.yml`
- **Required state:** Must enforce **`name: cron-runs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/logging/cron-runs.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

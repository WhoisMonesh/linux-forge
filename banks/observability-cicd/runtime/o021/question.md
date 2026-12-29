# [Change Request] Prometheus Alert Rule: CronJobMissed

Production change ticket **CR-6847** requires bringing **`Prometheus Alert Rule: CronJobMissed`** back into baseline compliance.

- **Target config:** `/opt/prometheus/alerts/CronJobMissed.yml`
- **Required state:** Must enforce **`alert: CronJobMissed`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/prometheus/alerts/CronJobMissed.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

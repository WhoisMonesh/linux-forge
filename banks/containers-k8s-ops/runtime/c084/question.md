# [Change Request] Helm Chart Metadata: cron-chart

Production change ticket **CR-2107** requires bringing **`Helm Chart Metadata: cron-chart`** back into baseline compliance.

- **Target config:** `/opt/helm/cron-chart/Chart.yaml`
- **Required state:** Must enforce **`name: cron-chart`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/helm/cron-chart/Chart.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

# [Change Request] Helm Chart Metadata: redis-chart

Production change ticket **CR-4264** requires bringing **`Helm Chart Metadata: redis-chart`** back into baseline compliance.

- **Target config:** `/opt/helm/redis-chart/Chart.yaml`
- **Required state:** Must enforce **`name: redis-chart`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/helm/redis-chart/Chart.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

# [Change Request] Helm Chart Metadata: api-chart

Production change ticket **CR-6822** requires bringing **`Helm Chart Metadata: api-chart`** back into baseline compliance.

- **Target config:** `/opt/helm/api-chart/Chart.yaml`
- **Required state:** Must enforce **`name: api-chart`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/helm/api-chart/Chart.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

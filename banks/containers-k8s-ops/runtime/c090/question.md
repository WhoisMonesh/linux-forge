# [Change Request] Helm Chart Metadata: cert-chart

Production change ticket **CR-4528** requires bringing **`Helm Chart Metadata: cert-chart`** back into baseline compliance.

- **Target config:** `/opt/helm/cert-chart/Chart.yaml`
- **Required state:** Must enforce **`name: cert-chart`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/helm/cert-chart/Chart.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

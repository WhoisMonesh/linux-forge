# [Compliance Audit Finding] Helm Chart Metadata: worker-chart

Internal security & reliability review raised finding **AUD-4932** for **Helm Chart Metadata: worker-chart**.

- **Evidence path:** `/opt/helm/worker-chart/Chart.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: worker-chart`**.

**Acceptance Criteria:**
- Audit `/opt/helm/worker-chart/Chart.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

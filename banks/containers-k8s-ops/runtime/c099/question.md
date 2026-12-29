# [Compliance Audit Finding] Helm Chart Metadata: canary-chart

Internal security & reliability review raised finding **AUD-8476** for **Helm Chart Metadata: canary-chart**.

- **Evidence path:** `/opt/helm/canary-chart/Chart.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: canary-chart`**.

**Acceptance Criteria:**
- Audit `/opt/helm/canary-chart/Chart.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

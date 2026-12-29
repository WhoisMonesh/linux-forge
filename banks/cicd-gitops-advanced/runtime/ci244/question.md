# [Compliance Audit Finding] Trivy Security Gate Config for delta

Internal security & reliability review raised finding **AUD-9085** for **Trivy Security Gate Config for delta**.

- **Evidence path:** `/opt/gitops/trivy/delta.yaml`
- **Control requirement:** Configuration must explicitly enforce **`scan target: delta`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/trivy/delta.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

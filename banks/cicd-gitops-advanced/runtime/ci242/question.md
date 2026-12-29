# [Compliance Audit Finding] Trivy Security Gate Config for beta

Internal security & reliability review raised finding **AUD-1366** for **Trivy Security Gate Config for beta**.

- **Evidence path:** `/opt/gitops/trivy/beta.yaml`
- **Control requirement:** Configuration must explicitly enforce **`scan target: beta`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/trivy/beta.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

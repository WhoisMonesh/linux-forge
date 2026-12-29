# [Compliance Audit Finding] Trivy Security Gate Config for nimbus

Internal security & reliability review raised finding **AUD-4259** for **Trivy Security Gate Config for nimbus**.

- **Evidence path:** `/opt/gitops/trivy/nimbus.yaml`
- **Control requirement:** Configuration must explicitly enforce **`scan target: nimbus`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/trivy/nimbus.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

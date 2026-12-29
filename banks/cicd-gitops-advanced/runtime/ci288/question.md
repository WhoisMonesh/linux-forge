# [Compliance Audit Finding] Trivy Security Gate Config for mercury

Internal security & reliability review raised finding **AUD-8475** for **Trivy Security Gate Config for mercury**.

- **Evidence path:** `/opt/gitops/trivy/mercury.yaml`
- **Control requirement:** Configuration must explicitly enforce **`scan target: mercury`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/trivy/mercury.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

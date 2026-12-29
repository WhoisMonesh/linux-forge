# [Compliance Audit Finding] Trivy Security Gate Config for fusion

Internal security & reliability review raised finding **AUD-9077** for **Trivy Security Gate Config for fusion**.

- **Evidence path:** `/opt/gitops/trivy/fusion.yaml`
- **Control requirement:** Configuration must explicitly enforce **`scan target: fusion`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/trivy/fusion.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

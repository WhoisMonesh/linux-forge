# [Compliance Audit Finding] Trivy Security Gate Config for helix

Internal security & reliability review raised finding **AUD-8282** for **Trivy Security Gate Config for helix**.

- **Evidence path:** `/opt/gitops/trivy/helix.yaml`
- **Control requirement:** Configuration must explicitly enforce **`scan target: helix`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/trivy/helix.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

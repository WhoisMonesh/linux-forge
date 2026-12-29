# [Compliance Audit Finding] Trivy Security Gate Config for glide

Internal security & reliability review raised finding **AUD-7257** for **Trivy Security Gate Config for glide**.

- **Evidence path:** `/opt/gitops/trivy/glide.yaml`
- **Control requirement:** Configuration must explicitly enforce **`scan target: glide`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/trivy/glide.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

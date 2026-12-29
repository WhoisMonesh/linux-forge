# [Compliance Audit Finding] Trivy Security Gate Config for cobalt

Internal security & reliability review raised finding **AUD-3219** for **Trivy Security Gate Config for cobalt**.

- **Evidence path:** `/opt/gitops/trivy/cobalt.yaml`
- **Control requirement:** Configuration must explicitly enforce **`scan target: cobalt`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/trivy/cobalt.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

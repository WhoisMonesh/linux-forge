# [Compliance Audit Finding] Flux Kustomization CR for epsilon

Internal security & reliability review raised finding **AUD-1793** for **Flux Kustomization CR for epsilon**.

- **Evidence path:** `/opt/gitops/flux/epsilon.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: epsilon`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/flux/epsilon.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

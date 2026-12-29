# [Compliance Audit Finding] Flux Kustomization CR for jet

Internal security & reliability review raised finding **AUD-9784** for **Flux Kustomization CR for jet**.

- **Evidence path:** `/opt/gitops/flux/jet.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: jet`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/flux/jet.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

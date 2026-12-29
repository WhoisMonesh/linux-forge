# [Compliance Audit Finding] Flux Kustomization CR for iron

Internal security & reliability review raised finding **AUD-2625** for **Flux Kustomization CR for iron**.

- **Evidence path:** `/opt/gitops/flux/iron.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: iron`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/flux/iron.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

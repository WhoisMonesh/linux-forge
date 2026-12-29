# [Compliance Audit Finding] Flux Kustomization CR for peak

Internal security & reliability review raised finding **AUD-3024** for **Flux Kustomization CR for peak**.

- **Evidence path:** `/opt/gitops/flux/peak.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: peak`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/flux/peak.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

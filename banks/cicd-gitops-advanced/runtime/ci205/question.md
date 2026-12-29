# [Compliance Audit Finding] Flux Kustomization CR for falcon

Internal security & reliability review raised finding **AUD-2635** for **Flux Kustomization CR for falcon**.

- **Evidence path:** `/opt/gitops/flux/falcon.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: falcon`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/flux/falcon.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

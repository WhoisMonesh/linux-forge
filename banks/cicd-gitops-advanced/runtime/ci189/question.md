# [Compliance Audit Finding] Flux Kustomization CR for apex

Internal security & reliability review raised finding **AUD-9411** for **Flux Kustomization CR for apex**.

- **Evidence path:** `/opt/gitops/flux/apex.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: apex`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/flux/apex.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

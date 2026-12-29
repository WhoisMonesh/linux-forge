# [Compliance Audit Finding] Flux Kustomization CR for nova

Internal security & reliability review raised finding **AUD-8109** for **Flux Kustomization CR for nova**.

- **Evidence path:** `/opt/gitops/flux/nova.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: nova`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/flux/nova.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

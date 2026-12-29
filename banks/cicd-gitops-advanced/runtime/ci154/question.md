# [Compliance Audit Finding] Argo CD Application CR for helix

Internal security & reliability review raised finding **AUD-9665** for **Argo CD Application CR for helix**.

- **Evidence path:** `/opt/gitops/argocd/helix.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: helix`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/argocd/helix.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

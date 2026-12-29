# [Compliance Audit Finding] Argo CD Application CR for lens

Internal security & reliability review raised finding **AUD-5363** for **Argo CD Application CR for lens**.

- **Evidence path:** `/opt/gitops/argocd/lens.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: lens`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/argocd/lens.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

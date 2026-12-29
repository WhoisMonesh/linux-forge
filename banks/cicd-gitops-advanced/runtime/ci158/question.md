# [Compliance Audit Finding] Argo CD Application CR for jet

Internal security & reliability review raised finding **AUD-6846** for **Argo CD Application CR for jet**.

- **Evidence path:** `/opt/gitops/argocd/jet.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: jet`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/argocd/jet.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Argo CD Application CR for forge

Internal security & reliability review raised finding **AUD-3367** for **Argo CD Application CR for forge**.

- **Evidence path:** `/opt/gitops/argocd/forge.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: forge`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/argocd/forge.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

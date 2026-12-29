# [Compliance Audit Finding] Argo CD Application CR for glide

Internal security & reliability review raised finding **AUD-7958** for **Argo CD Application CR for glide**.

- **Evidence path:** `/opt/gitops/argocd/glide.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: glide`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/argocd/glide.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

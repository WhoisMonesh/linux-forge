# [Compliance Audit Finding] Argo CD Application CR for meadow

Internal security & reliability review raised finding **AUD-9559** for **Argo CD Application CR for meadow**.

- **Evidence path:** `/opt/gitops/argocd/meadow.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: meadow`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/argocd/meadow.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

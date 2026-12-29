# [Compliance Audit Finding] Argo CD Application CR for carbon

Internal security & reliability review raised finding **AUD-6478** for **Argo CD Application CR for carbon**.

- **Evidence path:** `/opt/gitops/argocd/carbon.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: carbon`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/argocd/carbon.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

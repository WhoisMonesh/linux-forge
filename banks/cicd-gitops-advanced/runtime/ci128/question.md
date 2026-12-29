# [Compliance Audit Finding] Argo CD Application CR for omega

Internal security & reliability review raised finding **AUD-8894** for **Argo CD Application CR for omega**.

- **Evidence path:** `/opt/gitops/argocd/omega.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: omega`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/argocd/omega.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

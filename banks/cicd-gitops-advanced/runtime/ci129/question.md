# [Compliance Audit Finding] Argo CD Application CR for apex

Internal security & reliability review raised finding **AUD-7716** for **Argo CD Application CR for apex**.

- **Evidence path:** `/opt/gitops/argocd/apex.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: apex`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/argocd/apex.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

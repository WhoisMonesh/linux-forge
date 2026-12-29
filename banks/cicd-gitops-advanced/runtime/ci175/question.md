# [Compliance Audit Finding] Argo CD Application CR for oasis

Internal security & reliability review raised finding **AUD-3539** for **Argo CD Application CR for oasis**.

- **Evidence path:** `/opt/gitops/argocd/oasis.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: oasis`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/argocd/oasis.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

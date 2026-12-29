# [Compliance Audit Finding] Argo CD Application CR for nexus

Internal security & reliability review raised finding **AUD-7542** for **Argo CD Application CR for nexus**.

- **Evidence path:** `/opt/gitops/argocd/nexus.yaml`
- **Control requirement:** Configuration must explicitly enforce **`name: nexus`**.

**Acceptance Criteria:**
- Audit `/opt/gitops/argocd/nexus.yaml`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

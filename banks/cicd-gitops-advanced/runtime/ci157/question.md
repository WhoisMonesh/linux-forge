# [Change Request] Argo CD Application CR for jade

Production change ticket **CR-4269** requires bringing **`Argo CD Application CR for jade`** back into baseline compliance.

- **Target config:** `/opt/gitops/argocd/jade.yaml`
- **Required state:** Must enforce **`name: jade`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/argocd/jade.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

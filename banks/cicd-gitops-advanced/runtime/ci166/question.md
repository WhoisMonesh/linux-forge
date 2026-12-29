# [Change Request] Argo CD Application CR for matrix

Production change ticket **CR-9565** requires bringing **`Argo CD Application CR for matrix`** back into baseline compliance.

- **Target config:** `/opt/gitops/argocd/matrix.yaml`
- **Required state:** Must enforce **`name: matrix`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/argocd/matrix.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

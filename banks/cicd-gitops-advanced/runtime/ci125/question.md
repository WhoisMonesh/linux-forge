# [Change Request] Argo CD Application CR for epsilon

Production change ticket **CR-5345** requires bringing **`Argo CD Application CR for epsilon`** back into baseline compliance.

- **Target config:** `/opt/gitops/argocd/epsilon.yaml`
- **Required state:** Must enforce **`name: epsilon`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/argocd/epsilon.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

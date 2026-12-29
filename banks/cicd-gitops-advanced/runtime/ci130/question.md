# [Change Request] Argo CD Application CR for atlas

Production change ticket **CR-2052** requires bringing **`Argo CD Application CR for atlas`** back into baseline compliance.

- **Target config:** `/opt/gitops/argocd/atlas.yaml`
- **Required state:** Must enforce **`name: atlas`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/argocd/atlas.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

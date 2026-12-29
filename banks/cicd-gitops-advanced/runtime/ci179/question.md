# [Change Request] Argo CD Application CR for oxide

Production change ticket **CR-8504** requires bringing **`Argo CD Application CR for oxide`** back into baseline compliance.

- **Target config:** `/opt/gitops/argocd/oxide.yaml`
- **Required state:** Must enforce **`name: oxide`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/argocd/oxide.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

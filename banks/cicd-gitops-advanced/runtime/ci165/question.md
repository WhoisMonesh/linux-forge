# [Change Request] Argo CD Application CR for lunar

Production change ticket **CR-4652** requires bringing **`Argo CD Application CR for lunar`** back into baseline compliance.

- **Target config:** `/opt/gitops/argocd/lunar.yaml`
- **Required state:** Must enforce **`name: lunar`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/argocd/lunar.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

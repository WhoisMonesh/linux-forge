# [Change Request] Argo CD Application CR for gamma

Production change ticket **CR-1938** requires bringing **`Argo CD Application CR for gamma`** back into baseline compliance.

- **Target config:** `/opt/gitops/argocd/gamma.yaml`
- **Required state:** Must enforce **`name: gamma`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/argocd/gamma.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

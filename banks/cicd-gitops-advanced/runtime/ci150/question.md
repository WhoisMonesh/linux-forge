# [Change Request] Argo CD Application CR for fusion

Production change ticket **CR-2697** requires bringing **`Argo CD Application CR for fusion`** back into baseline compliance.

- **Target config:** `/opt/gitops/argocd/fusion.yaml`
- **Required state:** Must enforce **`name: fusion`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/argocd/fusion.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

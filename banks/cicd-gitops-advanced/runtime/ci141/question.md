# [Change Request] Argo CD Application CR for drift

Production change ticket **CR-4432** requires bringing **`Argo CD Application CR for drift`** back into baseline compliance.

- **Target config:** `/opt/gitops/argocd/drift.yaml`
- **Required state:** Must enforce **`name: drift`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/argocd/drift.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

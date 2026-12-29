# [Change Request] Flux Kustomization CR for crown

Production change ticket **CR-3087** requires bringing **`Flux Kustomization CR for crown`** back into baseline compliance.

- **Target config:** `/opt/gitops/flux/crown.yaml`
- **Required state:** Must enforce **`name: crown`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/flux/crown.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

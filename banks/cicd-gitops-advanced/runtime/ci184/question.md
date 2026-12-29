# [Change Request] Flux Kustomization CR for delta

Production change ticket **CR-3175** requires bringing **`Flux Kustomization CR for delta`** back into baseline compliance.

- **Target config:** `/opt/gitops/flux/delta.yaml`
- **Required state:** Must enforce **`name: delta`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/flux/delta.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

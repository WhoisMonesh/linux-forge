# [Change Request] Flux Kustomization CR for cloud

Production change ticket **CR-1383** requires bringing **`Flux Kustomization CR for cloud`** back into baseline compliance.

- **Target config:** `/opt/gitops/flux/cloud.yaml`
- **Required state:** Must enforce **`name: cloud`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/flux/cloud.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

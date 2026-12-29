# [Change Request] Flux Kustomization CR for legacy

Production change ticket **CR-7073** requires bringing **`Flux Kustomization CR for legacy`** back into baseline compliance.

- **Target config:** `/opt/gitops/flux/legacy.yaml`
- **Required state:** Must enforce **`name: legacy`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/flux/legacy.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

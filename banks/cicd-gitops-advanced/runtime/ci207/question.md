# [Change Request] Flux Kustomization CR for flare

Production change ticket **CR-9883** requires bringing **`Flux Kustomization CR for flare`** back into baseline compliance.

- **Target config:** `/opt/gitops/flux/flare.yaml`
- **Required state:** Must enforce **`name: flare`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/flux/flare.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

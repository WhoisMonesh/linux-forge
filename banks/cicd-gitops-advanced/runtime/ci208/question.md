# [Change Request] Flux Kustomization CR for forge

Production change ticket **CR-8561** requires bringing **`Flux Kustomization CR for forge`** back into baseline compliance.

- **Target config:** `/opt/gitops/flux/forge.yaml`
- **Required state:** Must enforce **`name: forge`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/flux/forge.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

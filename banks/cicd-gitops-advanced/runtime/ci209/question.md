# [Change Request] Flux Kustomization CR for frost

Production change ticket **CR-2604** requires bringing **`Flux Kustomization CR for frost`** back into baseline compliance.

- **Target config:** `/opt/gitops/flux/frost.yaml`
- **Required state:** Must enforce **`name: frost`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/flux/frost.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

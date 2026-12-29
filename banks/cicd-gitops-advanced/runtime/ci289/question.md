# [Change Request] Trivy Security Gate Config for mesh

Production change ticket **CR-2593** requires bringing **`Trivy Security Gate Config for mesh`** back into baseline compliance.

- **Target config:** `/opt/gitops/trivy/mesh.yaml`
- **Required state:** Must enforce **`scan target: mesh`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/trivy/mesh.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

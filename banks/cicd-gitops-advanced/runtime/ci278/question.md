# [Change Request] Trivy Security Gate Config for jet

Production change ticket **CR-1278** requires bringing **`Trivy Security Gate Config for jet`** back into baseline compliance.

- **Target config:** `/opt/gitops/trivy/jet.yaml`
- **Required state:** Must enforce **`scan target: jet`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/trivy/jet.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

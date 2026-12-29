# [Change Request] Trivy Security Gate Config for alpha

Production change ticket **CR-7068** requires bringing **`Trivy Security Gate Config for alpha`** back into baseline compliance.

- **Target config:** `/opt/gitops/trivy/alpha.yaml`
- **Required state:** Must enforce **`scan target: alpha`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/trivy/alpha.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

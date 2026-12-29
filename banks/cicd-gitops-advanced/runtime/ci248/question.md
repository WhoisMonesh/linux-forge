# [Change Request] Trivy Security Gate Config for omega

Production change ticket **CR-6091** requires bringing **`Trivy Security Gate Config for omega`** back into baseline compliance.

- **Target config:** `/opt/gitops/trivy/omega.yaml`
- **Required state:** Must enforce **`scan target: omega`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/trivy/omega.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

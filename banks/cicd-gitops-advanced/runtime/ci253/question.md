# [Change Request] Trivy Security Gate Config for carbon

Production change ticket **CR-5635** requires bringing **`Trivy Security Gate Config for carbon`** back into baseline compliance.

- **Target config:** `/opt/gitops/trivy/carbon.yaml`
- **Required state:** Must enforce **`scan target: carbon`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/trivy/carbon.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

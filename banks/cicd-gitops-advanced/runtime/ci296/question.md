# [Change Request] Trivy Security Gate Config for onyx

Production change ticket **CR-7559** requires bringing **`Trivy Security Gate Config for onyx`** back into baseline compliance.

- **Target config:** `/opt/gitops/trivy/onyx.yaml`
- **Required state:** Must enforce **`scan target: onyx`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/trivy/onyx.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

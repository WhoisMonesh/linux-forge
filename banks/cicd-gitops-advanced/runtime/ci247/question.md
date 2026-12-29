# [Change Request] Trivy Security Gate Config for theta

Production change ticket **CR-8037** requires bringing **`Trivy Security Gate Config for theta`** back into baseline compliance.

- **Target config:** `/opt/gitops/trivy/theta.yaml`
- **Required state:** Must enforce **`scan target: theta`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/trivy/theta.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

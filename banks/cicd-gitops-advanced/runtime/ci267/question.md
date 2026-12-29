# [Change Request] Trivy Security Gate Config for flare

Production change ticket **CR-3756** requires bringing **`Trivy Security Gate Config for flare`** back into baseline compliance.

- **Target config:** `/opt/gitops/trivy/flare.yaml`
- **Required state:** Must enforce **`scan target: flare`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/trivy/flare.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

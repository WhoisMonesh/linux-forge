# [Change Request] Trivy Security Gate Config for falcon

Production change ticket **CR-8541** requires bringing **`Trivy Security Gate Config for falcon`** back into baseline compliance.

- **Target config:** `/opt/gitops/trivy/falcon.yaml`
- **Required state:** Must enforce **`scan target: falcon`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/trivy/falcon.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

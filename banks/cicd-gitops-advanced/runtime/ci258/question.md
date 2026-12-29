# [Change Request] Trivy Security Gate Config for comet

Production change ticket **CR-6248** requires bringing **`Trivy Security Gate Config for comet`** back into baseline compliance.

- **Target config:** `/opt/gitops/trivy/comet.yaml`
- **Required state:** Must enforce **`scan target: comet`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/trivy/comet.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

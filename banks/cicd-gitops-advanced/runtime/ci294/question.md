# [Change Request] Trivy Security Gate Config for nova

Production change ticket **CR-1149** requires bringing **`Trivy Security Gate Config for nova`** back into baseline compliance.

- **Target config:** `/opt/gitops/trivy/nova.yaml`
- **Required state:** Must enforce **`scan target: nova`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/trivy/nova.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

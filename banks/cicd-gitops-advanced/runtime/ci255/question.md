# [Change Request] Trivy Security Gate Config for cipher

Production change ticket **CR-9365** requires bringing **`Trivy Security Gate Config for cipher`** back into baseline compliance.

- **Target config:** `/opt/gitops/trivy/cipher.yaml`
- **Required state:** Must enforce **`scan target: cipher`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/trivy/cipher.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

# [Change Request] Trivy Security Gate Config for kite

Production change ticket **CR-4643** requires bringing **`Trivy Security Gate Config for kite`** back into baseline compliance.

- **Target config:** `/opt/gitops/trivy/kite.yaml`
- **Required state:** Must enforce **`scan target: kite`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/gitops/trivy/kite.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

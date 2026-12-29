# [Change Request] Istio mTLS PeerAuth: hr (mtls)

Production change ticket **CR-5580** requires bringing **`Istio mTLS PeerAuth: hr (mtls)`** back into baseline compliance.

- **Target config:** `/opt/mesh/mtls/pa-hr.yaml`
- **Required state:** Must enforce **`name: hr-strict`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/mtls/pa-hr.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

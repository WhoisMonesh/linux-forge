# [Change Request] Istio mTLS PeerAuth: docs (mtls)

Production change ticket **CR-4750** requires bringing **`Istio mTLS PeerAuth: docs (mtls)`** back into baseline compliance.

- **Target config:** `/opt/mesh/mtls/pa-docs.yaml`
- **Required state:** Must enforce **`name: docs-strict`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/mtls/pa-docs.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

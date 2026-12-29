# [Change Request] Istio mTLS PeerAuth: meta (mtls)

Production change ticket **CR-1553** requires bringing **`Istio mTLS PeerAuth: meta (mtls)`** back into baseline compliance.

- **Target config:** `/opt/mesh/mtls/pa-meta.yaml`
- **Required state:** Must enforce **`name: meta-strict`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/mtls/pa-meta.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

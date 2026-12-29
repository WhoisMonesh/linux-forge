# [Change Request] Istio mTLS PeerAuth: evt (mtls)

Production change ticket **CR-3715** requires bringing **`Istio mTLS PeerAuth: evt (mtls)`** back into baseline compliance.

- **Target config:** `/opt/mesh/mtls/pa-evt.yaml`
- **Required state:** Must enforce **`name: evt-strict`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/mtls/pa-evt.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

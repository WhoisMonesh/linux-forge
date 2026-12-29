# [Change Request] Istio mTLS PeerAuth: flag (mtls)

Production change ticket **CR-7598** requires bringing **`Istio mTLS PeerAuth: flag (mtls)`** back into baseline compliance.

- **Target config:** `/opt/mesh/mtls/pa-flag.yaml`
- **Required state:** Must enforce **`name: flag-strict`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/mtls/pa-flag.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

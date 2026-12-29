# [Change Request] Istio mTLS PeerAuth: boot (mtls)

Production change ticket **CR-5408** requires bringing **`Istio mTLS PeerAuth: boot (mtls)`** back into baseline compliance.

- **Target config:** `/opt/mesh/mtls/pa-boot.yaml`
- **Required state:** Must enforce **`name: boot-strict`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/mtls/pa-boot.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

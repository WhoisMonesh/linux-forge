# [Change Request] Istio mTLS PeerAuth: fed (mtls)

Production change ticket **CR-4253** requires bringing **`Istio mTLS PeerAuth: fed (mtls)`** back into baseline compliance.

- **Target config:** `/opt/mesh/mtls/pa-fed.yaml`
- **Required state:** Must enforce **`name: fed-strict`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/mtls/pa-fed.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

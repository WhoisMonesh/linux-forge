# [Change Request] Istio mTLS PeerAuth: cert (mtls)

Production change ticket **CR-2589** requires bringing **`Istio mTLS PeerAuth: cert (mtls)`** back into baseline compliance.

- **Target config:** `/opt/mesh/mtls/pa-cert.yaml`
- **Required state:** Must enforce **`name: cert-strict`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/mtls/pa-cert.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

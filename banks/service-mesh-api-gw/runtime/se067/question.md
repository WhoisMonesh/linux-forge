# [Change Request] Istio mTLS PeerAuth: app (mtls)

Production change ticket **CR-9304** requires bringing **`Istio mTLS PeerAuth: app (mtls)`** back into baseline compliance.

- **Target config:** `/opt/mesh/mtls/pa-app.yaml`
- **Required state:** Must enforce **`name: app-strict`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/mtls/pa-app.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

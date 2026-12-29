# [Change Request] Envoy Cluster Config: cert (envoy)

Production change ticket **CR-5983** requires bringing **`Envoy Cluster Config: cert (envoy)`** back into baseline compliance.

- **Target config:** `/etc/envoy/clusters/cert.yaml`
- **Required state:** Must enforce **`name: cert_cluster`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/envoy/clusters/cert.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

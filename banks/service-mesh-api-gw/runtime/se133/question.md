# [Change Request] Envoy Cluster Config: bak (envoy)

Production change ticket **CR-9529** requires bringing **`Envoy Cluster Config: bak (envoy)`** back into baseline compliance.

- **Target config:** `/etc/envoy/clusters/bak.yaml`
- **Required state:** Must enforce **`name: bak_cluster`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/envoy/clusters/bak.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

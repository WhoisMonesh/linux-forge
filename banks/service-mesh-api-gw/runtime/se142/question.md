# [Change Request] Envoy Cluster Config: cdn (envoy)

Production change ticket **CR-9314** requires bringing **`Envoy Cluster Config: cdn (envoy)`** back into baseline compliance.

- **Target config:** `/etc/envoy/clusters/cdn.yaml`
- **Required state:** Must enforce **`name: cdn_cluster`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/envoy/clusters/cdn.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

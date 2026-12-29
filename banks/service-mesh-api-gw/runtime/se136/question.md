# [Change Request] Envoy Cluster Config: blob (envoy)

Production change ticket **CR-9687** requires bringing **`Envoy Cluster Config: blob (envoy)`** back into baseline compliance.

- **Target config:** `/etc/envoy/clusters/blob.yaml`
- **Required state:** Must enforce **`name: blob_cluster`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/envoy/clusters/blob.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

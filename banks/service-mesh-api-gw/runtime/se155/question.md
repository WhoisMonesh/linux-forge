# [Change Request] Envoy Cluster Config: edge (envoy)

Production change ticket **CR-9413** requires bringing **`Envoy Cluster Config: edge (envoy)`** back into baseline compliance.

- **Target config:** `/etc/envoy/clusters/edge.yaml`
- **Required state:** Must enforce **`name: edge_cluster`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/envoy/clusters/edge.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

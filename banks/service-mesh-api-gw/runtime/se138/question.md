# [Change Request] Envoy Cluster Config: bus (envoy)

Production change ticket **CR-1273** requires bringing **`Envoy Cluster Config: bus (envoy)`** back into baseline compliance.

- **Target config:** `/etc/envoy/clusters/bus.yaml`
- **Required state:** Must enforce **`name: bus_cluster`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/envoy/clusters/bus.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

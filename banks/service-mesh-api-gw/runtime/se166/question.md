# [Change Request] Envoy Cluster Config: geo (envoy)

Production change ticket **CR-4083** requires bringing **`Envoy Cluster Config: geo (envoy)`** back into baseline compliance.

- **Target config:** `/etc/envoy/clusters/geo.yaml`
- **Required state:** Must enforce **`name: geo_cluster`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/envoy/clusters/geo.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

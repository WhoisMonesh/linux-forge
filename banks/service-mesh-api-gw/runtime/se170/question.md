# [Change Request] Envoy Cluster Config: gw (envoy)

Production change ticket **CR-4325** requires bringing **`Envoy Cluster Config: gw (envoy)`** back into baseline compliance.

- **Target config:** `/etc/envoy/clusters/gw.yaml`
- **Required state:** Must enforce **`name: gw_cluster`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/envoy/clusters/gw.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

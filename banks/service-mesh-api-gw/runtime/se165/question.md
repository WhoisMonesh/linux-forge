# [Change Request] Envoy Cluster Config: fw (envoy)

Production change ticket **CR-7774** requires bringing **`Envoy Cluster Config: fw (envoy)`** back into baseline compliance.

- **Target config:** `/etc/envoy/clusters/fw.yaml`
- **Required state:** Must enforce **`name: fw_cluster`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/envoy/clusters/fw.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

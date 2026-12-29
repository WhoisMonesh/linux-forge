# [Change Request] Envoy Cluster Config: calc (envoy)

Production change ticket **CR-6172** requires bringing **`Envoy Cluster Config: calc (envoy)`** back into baseline compliance.

- **Target config:** `/etc/envoy/clusters/calc.yaml`
- **Required state:** Must enforce **`name: calc_cluster`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/envoy/clusters/calc.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

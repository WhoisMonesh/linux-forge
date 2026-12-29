# [Change Request] Envoy Cluster Config: hr (envoy)

Production change ticket **CR-6977** requires bringing **`Envoy Cluster Config: hr (envoy)`** back into baseline compliance.

- **Target config:** `/etc/envoy/clusters/hr.yaml`
- **Required state:** Must enforce **`name: hr_cluster`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/envoy/clusters/hr.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

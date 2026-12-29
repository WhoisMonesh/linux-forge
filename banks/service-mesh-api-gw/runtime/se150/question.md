# [Change Request] Envoy Cluster Config: cron (envoy)

Production change ticket **CR-5019** requires bringing **`Envoy Cluster Config: cron (envoy)`** back into baseline compliance.

- **Target config:** `/etc/envoy/clusters/cron.yaml`
- **Required state:** Must enforce **`name: cron_cluster`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/envoy/clusters/cron.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

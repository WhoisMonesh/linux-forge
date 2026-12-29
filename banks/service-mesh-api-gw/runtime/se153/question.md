# [Change Request] Envoy Cluster Config: dns (envoy)

Production change ticket **CR-1557** requires bringing **`Envoy Cluster Config: dns (envoy)`** back into baseline compliance.

- **Target config:** `/etc/envoy/clusters/dns.yaml`
- **Required state:** Must enforce **`name: dns_cluster`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/envoy/clusters/dns.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

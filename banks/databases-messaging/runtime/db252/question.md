# [Change Request] Elasticsearch Config: admin (elastic)

Production change ticket **CR-4228** requires bringing **`Elasticsearch Config: admin (elastic)`** back into baseline compliance.

- **Target config:** `/etc/elasticsearch/conf.d/admin.yml`
- **Required state:** Must enforce **`network.host: 127.0.0.1`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/elasticsearch/conf.d/admin.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

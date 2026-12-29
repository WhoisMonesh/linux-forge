# [Change Request] Elasticsearch Config: dashboard (elastic)

Production change ticket **CR-8494** requires bringing **`Elasticsearch Config: dashboard (elastic)`** back into baseline compliance.

- **Target config:** `/etc/elasticsearch/conf.d/dashboard.yml`
- **Required state:** Must enforce **`network.host: 127.0.0.1`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/elasticsearch/conf.d/dashboard.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

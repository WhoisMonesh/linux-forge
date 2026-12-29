# [Change Request] Elasticsearch Config: analytics (elastic)

Production change ticket **CR-5107** requires bringing **`Elasticsearch Config: analytics (elastic)`** back into baseline compliance.

- **Target config:** `/etc/elasticsearch/conf.d/analytics.yml`
- **Required state:** Must enforce **`network.host: 127.0.0.1`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/elasticsearch/conf.d/analytics.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

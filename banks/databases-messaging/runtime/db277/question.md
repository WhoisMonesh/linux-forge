# [Change Request] Elasticsearch Config: feed (elastic)

Production change ticket **CR-1868** requires bringing **`Elasticsearch Config: feed (elastic)`** back into baseline compliance.

- **Target config:** `/etc/elasticsearch/conf.d/feed.yml`
- **Required state:** Must enforce **`network.host: 127.0.0.1`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/elasticsearch/conf.d/feed.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

# [Change Request] Elasticsearch Config: forum (elastic)

Production change ticket **CR-3913** requires bringing **`Elasticsearch Config: forum (elastic)`** back into baseline compliance.

- **Target config:** `/etc/elasticsearch/conf.d/forum.yml`
- **Required state:** Must enforce **`network.host: 127.0.0.1`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/elasticsearch/conf.d/forum.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

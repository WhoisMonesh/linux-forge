# [Change Request] Elasticsearch Config: identity (elastic)

Production change ticket **CR-4116** requires bringing **`Elasticsearch Config: identity (elastic)`** back into baseline compliance.

- **Target config:** `/etc/elasticsearch/conf.d/identity.yml`
- **Required state:** Must enforce **`network.host: 127.0.0.1`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/elasticsearch/conf.d/identity.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

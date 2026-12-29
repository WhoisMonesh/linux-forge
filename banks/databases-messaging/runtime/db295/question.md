# [Change Request] Elasticsearch Config: jobs (elastic)

Production change ticket **CR-3469** requires bringing **`Elasticsearch Config: jobs (elastic)`** back into baseline compliance.

- **Target config:** `/etc/elasticsearch/conf.d/jobs.yml`
- **Required state:** Must enforce **`network.host: 127.0.0.1`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/elasticsearch/conf.d/jobs.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

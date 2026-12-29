# [SEV-2 Alert] Elasticsearch Config: geo (elastic)

Automated health checks flagged **Elasticsearch Config: geo (elastic)** (`DB285`) after a routine config audit.

- **Affected file:** `/etc/elasticsearch/conf.d/geo.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`network.host: 127.0.0.1`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/elasticsearch/conf.d/geo.yml` and remediate the faulty directive so **`network.host: 127.0.0.1`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

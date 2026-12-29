# [SEV-2 Alert] Elasticsearch Config: fraud (elastic)

Automated health checks flagged **Elasticsearch Config: fraud (elastic)** (`DB283`) after a routine config audit.

- **Affected file:** `/etc/elasticsearch/conf.d/fraud.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`network.host: 127.0.0.1`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/elasticsearch/conf.d/fraud.yml` and remediate the faulty directive so **`network.host: 127.0.0.1`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

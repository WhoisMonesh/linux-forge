# [SEV-2 Alert] Elasticsearch Config: invoice (elastic)

Automated health checks flagged **Elasticsearch Config: invoice (elastic)** (`DB294`) after a routine config audit.

- **Affected file:** `/etc/elasticsearch/conf.d/invoice.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`network.host: 127.0.0.1`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/elasticsearch/conf.d/invoice.yml` and remediate the faulty directive so **`network.host: 127.0.0.1`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

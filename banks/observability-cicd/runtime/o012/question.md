# [SEV-2 Alert] Prometheus Alert Rule: RedisDown

Automated health checks flagged **Prometheus Alert Rule: RedisDown** (`O012`) after a routine config audit.

- **Affected file:** `/opt/prometheus/alerts/RedisDown.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`alert: RedisDown`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/prometheus/alerts/RedisDown.yml` and remediate the faulty directive so **`alert: RedisDown`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

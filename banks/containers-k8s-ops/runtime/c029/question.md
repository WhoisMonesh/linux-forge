# [SEV-2 Alert] Compose Stack Definition: prom-grafana

Automated health checks flagged **Compose Stack Definition: prom-grafana** (`C029`) after a routine config audit.

- **Affected file:** `/opt/compose/prom-grafana/docker-compose.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`prom-grafana:`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/compose/prom-grafana/docker-compose.yml` and remediate the faulty directive so **`prom-grafana:`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

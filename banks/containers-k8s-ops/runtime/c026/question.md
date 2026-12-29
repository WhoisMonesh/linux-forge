# [SEV-2 Alert] Compose Stack Definition: api-redis

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **Compose Stack Definition: api-redis** (`C026`) after a routine config audit.

- **Affected file:** `/opt/compose/api-redis/docker-compose.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`api-redis:`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/compose/api-redis/docker-compose.yml` and remediate the faulty directive so **`api-redis:`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Compose Stack Definition: tempo-otel

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **Compose Stack Definition: tempo-otel** (`C042`) after a routine config audit.

- **Affected file:** `/opt/compose/tempo-otel/docker-compose.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`tempo-otel:`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/compose/tempo-otel/docker-compose.yml` and remediate the faulty directive so **`tempo-otel:`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

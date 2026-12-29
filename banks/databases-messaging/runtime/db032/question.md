# [SEV-2 Alert] PostgreSQL Tuning: forum (postgres)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **PostgreSQL Tuning: forum (postgres)** (`DB032`) after a routine config audit.

- **Affected file:** `/etc/postgresql/16/main/conf.d/forum.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`max_connections = 200`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postgresql/16/main/conf.d/forum.conf` and remediate the faulty directive so **`max_connections = 200`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

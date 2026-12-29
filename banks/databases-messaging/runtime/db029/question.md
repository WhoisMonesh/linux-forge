# [SEV-2 Alert] PostgreSQL Tuning: finance (postgres)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **PostgreSQL Tuning: finance (postgres)** (`DB029`) after a routine config audit.

- **Affected file:** `/etc/postgresql/16/main/conf.d/finance.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`max_connections = 200`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postgresql/16/main/conf.d/finance.conf` and remediate the faulty directive so **`max_connections = 200`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

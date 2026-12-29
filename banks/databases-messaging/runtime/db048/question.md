# [SEV-2 Alert] PostgreSQL Tuning: legal (postgres)

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **PostgreSQL Tuning: legal (postgres)** (`DB048`) after a routine config audit.

- **Affected file:** `/etc/postgresql/16/main/conf.d/legal.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`max_connections = 200`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postgresql/16/main/conf.d/legal.conf` and remediate the faulty directive so **`max_connections = 200`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

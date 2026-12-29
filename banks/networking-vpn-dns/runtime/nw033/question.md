# [SEV-2 Alert] BIND9 DNS Zone File for harbor.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **BIND9 DNS Zone File for harbor.internal** (`NW033`) after a routine config audit.

- **Affected file:** `/etc/bind/zones/db.harbor.internal`
- **Symptom:** Service compliance verification failed because the expected setting **`10.50.33.10`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/bind/zones/db.harbor.internal` and remediate the faulty directive so **`10.50.33.10`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

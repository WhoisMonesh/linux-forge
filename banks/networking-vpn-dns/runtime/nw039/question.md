# [SEV-2 Alert] BIND9 DNS Zone File for kernel.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **BIND9 DNS Zone File for kernel.internal** (`NW039`) after a routine config audit.

- **Affected file:** `/etc/bind/zones/db.kernel.internal`
- **Symptom:** Service compliance verification failed because the expected setting **`10.50.39.10`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/bind/zones/db.kernel.internal` and remediate the faulty directive so **`10.50.39.10`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

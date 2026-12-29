# [SEV-2 Alert] BIND9 DNS Zone File for fiber.internal

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **BIND9 DNS Zone File for fiber.internal** (`NW026`) after a routine config audit.

- **Affected file:** `/etc/bind/zones/db.fiber.internal`
- **Symptom:** Service compliance verification failed because the expected setting **`10.50.26.10`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/bind/zones/db.fiber.internal` and remediate the faulty directive so **`10.50.26.10`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

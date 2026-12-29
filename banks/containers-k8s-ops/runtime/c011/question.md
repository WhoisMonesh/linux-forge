# [SEV-2 Alert] Non-Root Dockerfile for prom-custom

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Automated health checks flagged **Non-Root Dockerfile for prom-custom** (`C011`) after a routine config audit.

- **Affected file:** `/opt/dockerfiles/prom-custom/Dockerfile`
- **Symptom:** Service compliance verification failed because the expected setting **`FROM prom/prometheus:v2.54.0`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/dockerfiles/prom-custom/Dockerfile` and remediate the faulty directive so **`FROM prom/prometheus:v2.54.0`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

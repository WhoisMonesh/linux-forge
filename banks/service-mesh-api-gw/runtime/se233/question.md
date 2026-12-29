# [SEV-2 Alert] Kong Declarative Route: ha (kong)

Automated health checks flagged **Kong Declarative Route: ha (kong)** (`SE233`) after a routine config audit.

- **Affected file:** `/etc/kong/routes/ha.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: ha-svc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/kong/routes/ha.yaml` and remediate the faulty directive so **`name: ha-svc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Kong Declarative Route: auto (kong)

Automated health checks flagged **Kong Declarative Route: auto (kong)** (`SE194`) after a routine config audit.

- **Affected file:** `/etc/kong/routes/auto.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: auto-svc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/kong/routes/auto.yaml` and remediate the faulty directive so **`name: auto-svc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

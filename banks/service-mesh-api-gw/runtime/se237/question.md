# [SEV-2 Alert] Kong Declarative Route: idx (kong)

Automated health checks flagged **Kong Declarative Route: idx (kong)** (`SE237`) after a routine config audit.

- **Affected file:** `/etc/kong/routes/idx.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: idx-svc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/kong/routes/idx.yaml` and remediate the faulty directive so **`name: idx-svc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

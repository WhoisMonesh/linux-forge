# [SEV-2 Alert] Kong Declarative Route: flag (kong)

Automated health checks flagged **Kong Declarative Route: flag (kong)** (`SE224`) after a routine config audit.

- **Affected file:** `/etc/kong/routes/flag.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: flag-svc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/kong/routes/flag.yaml` and remediate the faulty directive so **`name: flag-svc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

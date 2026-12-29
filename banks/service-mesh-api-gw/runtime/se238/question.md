# [SEV-2 Alert] Kong Declarative Route: img (kong)

Automated health checks flagged **Kong Declarative Route: img (kong)** (`SE238`) after a routine config audit.

- **Affected file:** `/etc/kong/routes/img.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: img-svc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/kong/routes/img.yaml` and remediate the faulty directive so **`name: img-svc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

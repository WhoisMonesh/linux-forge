# [SEV-2 Alert] Kong Declarative Route: batch (kong)

Automated health checks flagged **Kong Declarative Route: batch (kong)** (`SE196`) after a routine config audit.

- **Affected file:** `/etc/kong/routes/batch.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: batch-svc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/kong/routes/batch.yaml` and remediate the faulty directive so **`name: batch-svc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

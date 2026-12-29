# [SEV-2 Alert] Kong Declarative Route: alert (kong)

Automated health checks flagged **Kong Declarative Route: alert (kong)** (`SE189`) after a routine config audit.

- **Affected file:** `/etc/kong/routes/alert.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: alert-svc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/kong/routes/alert.yaml` and remediate the faulty directive so **`name: alert-svc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

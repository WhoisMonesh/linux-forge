# [SEV-2 Alert] Kong Declarative Route: fin (kong)

Automated health checks flagged **Kong Declarative Route: fin (kong)** (`SE223`) after a routine config audit.

- **Affected file:** `/etc/kong/routes/fin.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: fin-svc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/kong/routes/fin.yaml` and remediate the faulty directive so **`name: fin-svc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

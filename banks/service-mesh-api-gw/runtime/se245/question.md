# [SEV-2 Alert] Kong Declarative Route: mail (kong)

Automated health checks flagged **Kong Declarative Route: mail (kong)** (`SE245`) after a routine config audit.

- **Affected file:** `/etc/kong/routes/mail.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: mail-svc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/kong/routes/mail.yaml` and remediate the faulty directive so **`name: mail-svc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

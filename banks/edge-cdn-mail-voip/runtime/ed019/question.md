# [SEV-2 Alert] Postfix Transport Map: cert (postfix)

Automated health checks flagged **Postfix Transport Map: cert (postfix)** (`ED019`) after a routine config audit.

- **Affected file:** `/etc/postfix/maps/cert.cf`
- **Symptom:** Service compliance verification failed because the expected setting **`cert.corp.internal`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postfix/maps/cert.cf` and remediate the faulty directive so **`cert.corp.internal`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

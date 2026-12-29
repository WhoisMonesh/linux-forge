# [SEV-2 Alert] Postfix Transport Map: idx (postfix)

Automated health checks flagged **Postfix Transport Map: idx (postfix)** (`ED051`) after a routine config audit.

- **Affected file:** `/etc/postfix/maps/idx.cf`
- **Symptom:** Service compliance verification failed because the expected setting **`idx.corp.internal`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postfix/maps/idx.cf` and remediate the faulty directive so **`idx.corp.internal`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

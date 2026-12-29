# [SEV-2 Alert] Postfix Transport Map: api (postfix)

Automated health checks flagged **Postfix Transport Map: api (postfix)** (`ED004`) after a routine config audit.

- **Affected file:** `/etc/postfix/maps/api.cf`
- **Symptom:** Service compliance verification failed because the expected setting **`api.corp.internal`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postfix/maps/api.cf` and remediate the faulty directive so **`api.corp.internal`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

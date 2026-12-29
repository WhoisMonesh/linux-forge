# [SEV-2 Alert] Postfix Transport Map: cms (postfix)

Automated health checks flagged **Postfix Transport Map: cms (postfix)** (`ED023`) after a routine config audit.

- **Affected file:** `/etc/postfix/maps/cms.cf`
- **Symptom:** Service compliance verification failed because the expected setting **`cms.corp.internal`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postfix/maps/cms.cf` and remediate the faulty directive so **`cms.corp.internal`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

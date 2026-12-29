# [SEV-2 Alert] Postfix Transport Map: evt (postfix)

Automated health checks flagged **Postfix Transport Map: evt (postfix)** (`ED033`) after a routine config audit.

- **Affected file:** `/etc/postfix/maps/evt.cf`
- **Symptom:** Service compliance verification failed because the expected setting **`evt.corp.internal`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postfix/maps/evt.cf` and remediate the faulty directive so **`evt.corp.internal`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

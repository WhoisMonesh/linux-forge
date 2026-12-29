# [SEV-2 Alert] Postfix Transport Map: cdn (postfix)

Automated health checks flagged **Postfix Transport Map: cdn (postfix)** (`ED018`) after a routine config audit.

- **Affected file:** `/etc/postfix/maps/cdn.cf`
- **Symptom:** Service compliance verification failed because the expected setting **`cdn.corp.internal`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postfix/maps/cdn.cf` and remediate the faulty directive so **`cdn.corp.internal`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

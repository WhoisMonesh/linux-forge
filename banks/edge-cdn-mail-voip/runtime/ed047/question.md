# [SEV-2 Alert] Postfix Transport Map: ha (postfix)

Automated health checks flagged **Postfix Transport Map: ha (postfix)** (`ED047`) after a routine config audit.

- **Affected file:** `/etc/postfix/maps/ha.cf`
- **Symptom:** Service compliance verification failed because the expected setting **`ha.corp.internal`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postfix/maps/ha.cf` and remediate the faulty directive so **`ha.corp.internal`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

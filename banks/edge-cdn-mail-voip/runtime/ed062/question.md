# [SEV-2 Alert] Postfix Transport Map: meta (postfix)

Automated health checks flagged **Postfix Transport Map: meta (postfix)** (`ED062`) after a routine config audit.

- **Affected file:** `/etc/postfix/maps/meta.cf`
- **Symptom:** Service compliance verification failed because the expected setting **`meta.corp.internal`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postfix/maps/meta.cf` and remediate the faulty directive so **`meta.corp.internal`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

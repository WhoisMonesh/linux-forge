# [SEV-2 Alert] Postfix Transport Map: boot (postfix)

Automated health checks flagged **Postfix Transport Map: boot (postfix)** (`ED013`) after a routine config audit.

- **Affected file:** `/etc/postfix/maps/boot.cf`
- **Symptom:** Service compliance verification failed because the expected setting **`boot.corp.internal`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postfix/maps/boot.cf` and remediate the faulty directive so **`boot.corp.internal`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

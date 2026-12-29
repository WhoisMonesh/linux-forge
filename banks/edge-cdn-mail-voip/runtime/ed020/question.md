# [SEV-2 Alert] Postfix Transport Map: chat (postfix)

Automated health checks flagged **Postfix Transport Map: chat (postfix)** (`ED020`) after a routine config audit.

- **Affected file:** `/etc/postfix/maps/chat.cf`
- **Symptom:** Service compliance verification failed because the expected setting **`chat.corp.internal`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postfix/maps/chat.cf` and remediate the faulty directive so **`chat.corp.internal`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

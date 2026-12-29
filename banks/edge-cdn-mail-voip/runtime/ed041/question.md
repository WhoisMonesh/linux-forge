# [SEV-2 Alert] Postfix Transport Map: fw (postfix)

Automated health checks flagged **Postfix Transport Map: fw (postfix)** (`ED041`) after a routine config audit.

- **Affected file:** `/etc/postfix/maps/fw.cf`
- **Symptom:** Service compliance verification failed because the expected setting **`fw.corp.internal`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postfix/maps/fw.cf` and remediate the faulty directive so **`fw.corp.internal`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

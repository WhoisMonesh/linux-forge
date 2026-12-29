# [SEV-2 Alert] Postfix Transport Map: kiosk (postfix)

Automated health checks flagged **Postfix Transport Map: kiosk (postfix)** (`ED057`) after a routine config audit.

- **Affected file:** `/etc/postfix/maps/kiosk.cf`
- **Symptom:** Service compliance verification failed because the expected setting **`kiosk.corp.internal`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/postfix/maps/kiosk.cf` and remediate the faulty directive so **`kiosk.corp.internal`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

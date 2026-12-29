# [SEV-2 Alert] SSSD Domain Profile: chat (sssd)

Automated health checks flagged **SSSD Domain Profile: chat (sssd)** (`IA144`) after a routine config audit.

- **Affected file:** `/etc/sssd/conf.d/chat.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`[domain/chat.internal]`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/sssd/conf.d/chat.conf` and remediate the faulty directive so **`[domain/chat.internal]`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

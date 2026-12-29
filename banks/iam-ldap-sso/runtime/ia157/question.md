# [SEV-2 Alert] SSSD Domain Profile: evt (sssd)

Automated health checks flagged **SSSD Domain Profile: evt (sssd)** (`IA157`) after a routine config audit.

- **Affected file:** `/etc/sssd/conf.d/evt.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`[domain/evt.internal]`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/sssd/conf.d/evt.conf` and remediate the faulty directive so **`[domain/evt.internal]`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

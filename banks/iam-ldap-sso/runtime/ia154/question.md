# [SEV-2 Alert] SSSD Domain Profile: docs (sssd)

Automated health checks flagged **SSSD Domain Profile: docs (sssd)** (`IA154`) after a routine config audit.

- **Affected file:** `/etc/sssd/conf.d/docs.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`[domain/docs.internal]`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/sssd/conf.d/docs.conf` and remediate the faulty directive so **`[domain/docs.internal]`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

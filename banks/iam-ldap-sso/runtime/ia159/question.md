# [SEV-2 Alert] SSSD Domain Profile: fed (sssd)

Automated health checks flagged **SSSD Domain Profile: fed (sssd)** (`IA159`) after a routine config audit.

- **Affected file:** `/etc/sssd/conf.d/fed.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`[domain/fed.internal]`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/sssd/conf.d/fed.conf` and remediate the faulty directive so **`[domain/fed.internal]`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] SSSD Domain Profile: geo (sssd)

Automated health checks flagged **SSSD Domain Profile: geo (sssd)** (`IA166`) after a routine config audit.

- **Affected file:** `/etc/sssd/conf.d/geo.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`[domain/geo.internal]`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/sssd/conf.d/geo.conf` and remediate the faulty directive so **`[domain/geo.internal]`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] SSSD Domain Profile: job (sssd)

Automated health checks flagged **SSSD Domain Profile: job (sssd)** (`IA179`) after a routine config audit.

- **Affected file:** `/etc/sssd/conf.d/job.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`[domain/job.internal]`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/sssd/conf.d/job.conf` and remediate the faulty directive so **`[domain/job.internal]`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

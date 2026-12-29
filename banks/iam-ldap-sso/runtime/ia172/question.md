# [SEV-2 Alert] SSSD Domain Profile: hook (sssd)

Automated health checks flagged **SSSD Domain Profile: hook (sssd)** (`IA172`) after a routine config audit.

- **Affected file:** `/etc/sssd/conf.d/hook.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`[domain/hook.internal]`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/sssd/conf.d/hook.conf` and remediate the faulty directive so **`[domain/hook.internal]`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

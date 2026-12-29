# [SEV-2 Alert] Samba Share Block: api (smb)

Automated health checks flagged **Samba Share Block: api (smb)** (`ST190`) after a routine config audit.

- **Affected file:** `/etc/samba/conf.d/api.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`path = /srv/smb/api`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/samba/conf.d/api.conf` and remediate the faulty directive so **`path = /srv/smb/api`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

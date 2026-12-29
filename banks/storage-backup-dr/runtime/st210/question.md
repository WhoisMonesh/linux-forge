# [SEV-2 Alert] Samba Share Block: core (smb)

Automated health checks flagged **Samba Share Block: core (smb)** (`ST210`) after a routine config audit.

- **Affected file:** `/etc/samba/conf.d/core.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`path = /srv/smb/core`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/samba/conf.d/core.conf` and remediate the faulty directive so **`path = /srv/smb/core`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

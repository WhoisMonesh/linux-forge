# [SEV-2 Alert] Samba Share Block: geo (smb)

Automated health checks flagged **Samba Share Block: geo (smb)** (`ST228`) after a routine config audit.

- **Affected file:** `/etc/samba/conf.d/geo.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`path = /srv/smb/geo`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/samba/conf.d/geo.conf` and remediate the faulty directive so **`path = /srv/smb/geo`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

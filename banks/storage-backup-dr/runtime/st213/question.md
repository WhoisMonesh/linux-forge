# [SEV-2 Alert] Samba Share Block: data (smb)

Automated health checks flagged **Samba Share Block: data (smb)** (`ST213`) after a routine config audit.

- **Affected file:** `/etc/samba/conf.d/data.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`path = /srv/smb/data`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/samba/conf.d/data.conf` and remediate the faulty directive so **`path = /srv/smb/data`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

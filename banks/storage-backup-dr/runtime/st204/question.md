# [SEV-2 Alert] Samba Share Block: cdn (smb)

Automated health checks flagged **Samba Share Block: cdn (smb)** (`ST204`) after a routine config audit.

- **Affected file:** `/etc/samba/conf.d/cdn.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`path = /srv/smb/cdn`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/samba/conf.d/cdn.conf` and remediate the faulty directive so **`path = /srv/smb/cdn`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

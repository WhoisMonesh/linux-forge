# [SEV-2 Alert] Samba Share Block: batch (smb)

Automated health checks flagged **Samba Share Block: batch (smb)** (`ST196`) after a routine config audit.

- **Affected file:** `/etc/samba/conf.d/batch.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`path = /srv/smb/batch`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/samba/conf.d/batch.conf` and remediate the faulty directive so **`path = /srv/smb/batch`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

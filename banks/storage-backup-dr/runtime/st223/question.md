# [SEV-2 Alert] Samba Share Block: fin (smb)

Automated health checks flagged **Samba Share Block: fin (smb)** (`ST223`) after a routine config audit.

- **Affected file:** `/etc/samba/conf.d/fin.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`path = /srv/smb/fin`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/samba/conf.d/fin.conf` and remediate the faulty directive so **`path = /srv/smb/fin`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

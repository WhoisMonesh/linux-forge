# [SEV-2 Alert] Samba Share Block: job (smb)

Automated health checks flagged **Samba Share Block: job (smb)** (`ST241`) after a routine config audit.

- **Affected file:** `/etc/samba/conf.d/job.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`path = /srv/smb/job`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/samba/conf.d/job.conf` and remediate the faulty directive so **`path = /srv/smb/job`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

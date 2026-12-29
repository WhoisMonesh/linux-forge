# [SEV-2 Alert] Samba Share Block: cli (smb)

Automated health checks flagged **Samba Share Block: cli (smb)** (`ST208`) after a routine config audit.

- **Affected file:** `/etc/samba/conf.d/cli.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`path = /srv/smb/cli`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/samba/conf.d/cli.conf` and remediate the faulty directive so **`path = /srv/smb/cli`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

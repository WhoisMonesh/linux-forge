# [SEV-2 Alert] Samba Share Block: edge (smb)

Automated health checks flagged **Samba Share Block: edge (smb)** (`ST217`) after a routine config audit.

- **Affected file:** `/etc/samba/conf.d/edge.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`path = /srv/smb/edge`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/samba/conf.d/edge.conf` and remediate the faulty directive so **`path = /srv/smb/edge`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

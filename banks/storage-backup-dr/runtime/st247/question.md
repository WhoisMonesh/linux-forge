# [SEV-2 Alert] Samba Share Block: mesh (smb)

Automated health checks flagged **Samba Share Block: mesh (smb)** (`ST247`) after a routine config audit.

- **Affected file:** `/etc/samba/conf.d/mesh.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`path = /srv/smb/mesh`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/samba/conf.d/mesh.conf` and remediate the faulty directive so **`path = /srv/smb/mesh`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

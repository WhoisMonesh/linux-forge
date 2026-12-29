# [SEV-2 Alert] Samba Share Block: bill (smb)

Automated health checks flagged **Samba Share Block: bill (smb)** (`ST197`) after a routine config audit.

- **Affected file:** `/etc/samba/conf.d/bill.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`path = /srv/smb/bill`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/samba/conf.d/bill.conf` and remediate the faulty directive so **`path = /srv/smb/bill`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Dovecot Mailbox Config: mesh (dovecot)

Automated health checks flagged **Dovecot Mailbox Config: mesh (dovecot)** (`ED123`) after a routine config audit.

- **Affected file:** `/etc/dovecot/conf.d/90-mesh.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`namespace mesh`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/dovecot/conf.d/90-mesh.conf` and remediate the faulty directive so **`namespace mesh`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

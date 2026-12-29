# [SEV-2 Alert] Dovecot Mailbox Config: key (dovecot)

Automated health checks flagged **Dovecot Mailbox Config: key (dovecot)** (`ED118`) after a routine config audit.

- **Affected file:** `/etc/dovecot/conf.d/90-key.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`namespace key`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/dovecot/conf.d/90-key.conf` and remediate the faulty directive so **`namespace key`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

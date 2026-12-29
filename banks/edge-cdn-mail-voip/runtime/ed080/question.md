# [SEV-2 Alert] Dovecot Mailbox Config: cdn (dovecot)

Automated health checks flagged **Dovecot Mailbox Config: cdn (dovecot)** (`ED080`) after a routine config audit.

- **Affected file:** `/etc/dovecot/conf.d/90-cdn.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`namespace cdn`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/dovecot/conf.d/90-cdn.conf` and remediate the faulty directive so **`namespace cdn`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

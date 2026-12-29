# [SEV-2 Alert] Dovecot Mailbox Config: auto (dovecot)

Automated health checks flagged **Dovecot Mailbox Config: auto (dovecot)** (`ED070`) after a routine config audit.

- **Affected file:** `/etc/dovecot/conf.d/90-auto.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`namespace auto`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/dovecot/conf.d/90-auto.conf` and remediate the faulty directive so **`namespace auto`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

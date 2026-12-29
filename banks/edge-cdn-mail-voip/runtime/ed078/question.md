# [SEV-2 Alert] Dovecot Mailbox Config: calc (dovecot)

Automated health checks flagged **Dovecot Mailbox Config: calc (dovecot)** (`ED078`) after a routine config audit.

- **Affected file:** `/etc/dovecot/conf.d/90-calc.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`namespace calc`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/dovecot/conf.d/90-calc.conf` and remediate the faulty directive so **`namespace calc`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

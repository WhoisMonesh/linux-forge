# [SEV-2 Alert] Dovecot Mailbox Config: hr (dovecot)

Automated health checks flagged **Dovecot Mailbox Config: hr (dovecot)** (`ED111`) after a routine config audit.

- **Affected file:** `/etc/dovecot/conf.d/90-hr.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`namespace hr`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/dovecot/conf.d/90-hr.conf` and remediate the faulty directive so **`namespace hr`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

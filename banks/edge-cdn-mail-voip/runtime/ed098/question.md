# [SEV-2 Alert] Dovecot Mailbox Config: file (dovecot)

Automated health checks flagged **Dovecot Mailbox Config: file (dovecot)** (`ED098`) after a routine config audit.

- **Affected file:** `/etc/dovecot/conf.d/90-file.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`namespace file`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/dovecot/conf.d/90-file.conf` and remediate the faulty directive so **`namespace file`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

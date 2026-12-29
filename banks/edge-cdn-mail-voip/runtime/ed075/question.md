# [SEV-2 Alert] Dovecot Mailbox Config: boot (dovecot)

Automated health checks flagged **Dovecot Mailbox Config: boot (dovecot)** (`ED075`) after a routine config audit.

- **Affected file:** `/etc/dovecot/conf.d/90-boot.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`namespace boot`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/dovecot/conf.d/90-boot.conf` and remediate the faulty directive so **`namespace boot`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

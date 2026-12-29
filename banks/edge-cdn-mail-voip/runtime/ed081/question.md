# [SEV-2 Alert] Dovecot Mailbox Config: cert (dovecot)

Automated health checks flagged **Dovecot Mailbox Config: cert (dovecot)** (`ED081`) after a routine config audit.

- **Affected file:** `/etc/dovecot/conf.d/90-cert.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`namespace cert`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/dovecot/conf.d/90-cert.conf` and remediate the faulty directive so **`namespace cert`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

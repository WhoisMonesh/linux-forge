# [SEV-2 Alert] Dovecot Mailbox Config: db (dovecot)

Automated health checks flagged **Dovecot Mailbox Config: db (dovecot)** (`ED090`) after a routine config audit.

- **Affected file:** `/etc/dovecot/conf.d/90-db.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`namespace db`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/dovecot/conf.d/90-db.conf` and remediate the faulty directive so **`namespace db`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

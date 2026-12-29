# [SEV-2 Alert] Dovecot Mailbox Config: git (dovecot)

Automated health checks flagged **Dovecot Mailbox Config: git (dovecot)** (`ED105`) after a routine config audit.

- **Affected file:** `/etc/dovecot/conf.d/90-git.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`namespace git`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/dovecot/conf.d/90-git.conf` and remediate the faulty directive so **`namespace git`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

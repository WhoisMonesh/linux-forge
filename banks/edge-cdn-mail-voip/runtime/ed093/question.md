# [SEV-2 Alert] Dovecot Mailbox Config: edge (dovecot)

Automated health checks flagged **Dovecot Mailbox Config: edge (dovecot)** (`ED093`) after a routine config audit.

- **Affected file:** `/etc/dovecot/conf.d/90-edge.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`namespace edge`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/dovecot/conf.d/90-edge.conf` and remediate the faulty directive so **`namespace edge`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [Compliance Audit Finding] Dovecot Mailbox Config: job (dovecot)

Internal security & reliability review raised finding **AUD-2287** for **Dovecot Mailbox Config: job (dovecot)**.

- **Evidence path:** `/etc/dovecot/conf.d/90-job.conf`
- **Control requirement:** Configuration must explicitly enforce **`namespace job`**.

**Acceptance Criteria:**
- Audit `/etc/dovecot/conf.d/90-job.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

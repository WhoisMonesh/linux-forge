# [Compliance Audit Finding] Dovecot Mailbox Config: core (dovecot)

Internal security & reliability review raised finding **AUD-4564** for **Dovecot Mailbox Config: core (dovecot)**.

- **Evidence path:** `/etc/dovecot/conf.d/90-core.conf`
- **Control requirement:** Configuration must explicitly enforce **`namespace core`**.

**Acceptance Criteria:**
- Audit `/etc/dovecot/conf.d/90-core.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

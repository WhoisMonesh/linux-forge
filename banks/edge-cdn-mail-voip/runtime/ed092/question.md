# [Compliance Audit Finding] Dovecot Mailbox Config: docs (dovecot)

Internal security & reliability review raised finding **AUD-3288** for **Dovecot Mailbox Config: docs (dovecot)**.

- **Evidence path:** `/etc/dovecot/conf.d/90-docs.conf`
- **Control requirement:** Configuration must explicitly enforce **`namespace docs`**.

**Acceptance Criteria:**
- Audit `/etc/dovecot/conf.d/90-docs.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

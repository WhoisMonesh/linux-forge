# [Compliance Audit Finding] Dovecot Mailbox Config: chat (dovecot)

Internal security & reliability review raised finding **AUD-1449** for **Dovecot Mailbox Config: chat (dovecot)**.

- **Evidence path:** `/etc/dovecot/conf.d/90-chat.conf`
- **Control requirement:** Configuration must explicitly enforce **`namespace chat`**.

**Acceptance Criteria:**
- Audit `/etc/dovecot/conf.d/90-chat.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

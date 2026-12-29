# [Compliance Audit Finding] Dovecot Mailbox Config: fw (dovecot)

Internal security & reliability review raised finding **AUD-2239** for **Dovecot Mailbox Config: fw (dovecot)**.

- **Evidence path:** `/etc/dovecot/conf.d/90-fw.conf`
- **Control requirement:** Configuration must explicitly enforce **`namespace fw`**.

**Acceptance Criteria:**
- Audit `/etc/dovecot/conf.d/90-fw.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

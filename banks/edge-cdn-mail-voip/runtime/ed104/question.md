# [Compliance Audit Finding] Dovecot Mailbox Config: geo (dovecot)

Internal security & reliability review raised finding **AUD-5948** for **Dovecot Mailbox Config: geo (dovecot)**.

- **Evidence path:** `/etc/dovecot/conf.d/90-geo.conf`
- **Control requirement:** Configuration must explicitly enforce **`namespace geo`**.

**Acceptance Criteria:**
- Audit `/etc/dovecot/conf.d/90-geo.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

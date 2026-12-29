# [Compliance Audit Finding] Dovecot Mailbox Config: adm (dovecot)

Internal security & reliability review raised finding **AUD-6764** for **Dovecot Mailbox Config: adm (dovecot)**.

- **Evidence path:** `/etc/dovecot/conf.d/90-adm.conf`
- **Control requirement:** Configuration must explicitly enforce **`namespace adm`**.

**Acceptance Criteria:**
- Audit `/etc/dovecot/conf.d/90-adm.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

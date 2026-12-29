# [Compliance Audit Finding] Dovecot Mailbox Config: idx (dovecot)

Internal security & reliability review raised finding **AUD-5694** for **Dovecot Mailbox Config: idx (dovecot)**.

- **Evidence path:** `/etc/dovecot/conf.d/90-idx.conf`
- **Control requirement:** Configuration must explicitly enforce **`namespace idx`**.

**Acceptance Criteria:**
- Audit `/etc/dovecot/conf.d/90-idx.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

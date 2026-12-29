# [Compliance Audit Finding] Dovecot Mailbox Config: meta (dovecot)

Internal security & reliability review raised finding **AUD-6885** for **Dovecot Mailbox Config: meta (dovecot)**.

- **Evidence path:** `/etc/dovecot/conf.d/90-meta.conf`
- **Control requirement:** Configuration must explicitly enforce **`namespace meta`**.

**Acceptance Criteria:**
- Audit `/etc/dovecot/conf.d/90-meta.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

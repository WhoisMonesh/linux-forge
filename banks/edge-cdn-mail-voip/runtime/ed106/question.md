# [Compliance Audit Finding] Dovecot Mailbox Config: gql (dovecot)

Internal security & reliability review raised finding **AUD-1506** for **Dovecot Mailbox Config: gql (dovecot)**.

- **Evidence path:** `/etc/dovecot/conf.d/90-gql.conf`
- **Control requirement:** Configuration must explicitly enforce **`namespace gql`**.

**Acceptance Criteria:**
- Audit `/etc/dovecot/conf.d/90-gql.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

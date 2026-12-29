# [Compliance Audit Finding] Squid ACL Policy: bill (squid)

Internal security & reliability review raised finding **AUD-9570** for **Squid ACL Policy: bill (squid)**.

- **Evidence path:** `/etc/squid/conf.d/bill.conf`
- **Control requirement:** Configuration must explicitly enforce **`allow_bill`**.

**Acceptance Criteria:**
- Audit `/etc/squid/conf.d/bill.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Squid ACL Policy: idx (squid)

Internal security & reliability review raised finding **AUD-7066** for **Squid ACL Policy: idx (squid)**.

- **Evidence path:** `/etc/squid/conf.d/idx.conf`
- **Control requirement:** Configuration must explicitly enforce **`allow_idx`**.

**Acceptance Criteria:**
- Audit `/etc/squid/conf.d/idx.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

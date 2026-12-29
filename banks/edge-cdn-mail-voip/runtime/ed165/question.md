# [Compliance Audit Finding] Squid ACL Policy: fw (squid)

Internal security & reliability review raised finding **AUD-3633** for **Squid ACL Policy: fw (squid)**.

- **Evidence path:** `/etc/squid/conf.d/fw.conf`
- **Control requirement:** Configuration must explicitly enforce **`allow_fw`**.

**Acceptance Criteria:**
- Audit `/etc/squid/conf.d/fw.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

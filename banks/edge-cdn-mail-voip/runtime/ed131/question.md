# [Compliance Audit Finding] Squid ACL Policy: auth (squid)

Internal security & reliability review raised finding **AUD-5757** for **Squid ACL Policy: auth (squid)**.

- **Evidence path:** `/etc/squid/conf.d/auth.conf`
- **Control requirement:** Configuration must explicitly enforce **`allow_auth`**.

**Acceptance Criteria:**
- Audit `/etc/squid/conf.d/auth.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

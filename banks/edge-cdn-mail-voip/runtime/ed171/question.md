# [Compliance Audit Finding] Squid ACL Policy: ha (squid)

Internal security & reliability review raised finding **AUD-9973** for **Squid ACL Policy: ha (squid)**.

- **Evidence path:** `/etc/squid/conf.d/ha.conf`
- **Control requirement:** Configuration must explicitly enforce **`allow_ha`**.

**Acceptance Criteria:**
- Audit `/etc/squid/conf.d/ha.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

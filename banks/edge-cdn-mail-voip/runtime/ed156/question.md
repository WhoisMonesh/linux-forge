# [Compliance Audit Finding] Squid ACL Policy: etl (squid)

Internal security & reliability review raised finding **AUD-2559** for **Squid ACL Policy: etl (squid)**.

- **Evidence path:** `/etc/squid/conf.d/etl.conf`
- **Control requirement:** Configuration must explicitly enforce **`allow_etl`**.

**Acceptance Criteria:**
- Audit `/etc/squid/conf.d/etl.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Squid ACL Policy: kiosk (squid)

Internal security & reliability review raised finding **AUD-8381** for **Squid ACL Policy: kiosk (squid)**.

- **Evidence path:** `/etc/squid/conf.d/kiosk.conf`
- **Control requirement:** Configuration must explicitly enforce **`allow_kiosk`**.

**Acceptance Criteria:**
- Audit `/etc/squid/conf.d/kiosk.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

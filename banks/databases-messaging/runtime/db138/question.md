# [Compliance Audit Finding] Redis Hardening: helpdesk (redis)

Internal security & reliability review raised finding **AUD-8098** for **Redis Hardening: helpdesk (redis)**.

- **Evidence path:** `/etc/redis/conf.d/helpdesk.conf`
- **Control requirement:** Configuration must explicitly enforce **`bind 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/redis/conf.d/helpdesk.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

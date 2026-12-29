# [Compliance Audit Finding] Redis Hardening: crm (redis)

Internal security & reliability review raised finding **AUD-7877** for **Redis Hardening: crm (redis)**.

- **Evidence path:** `/etc/redis/conf.d/crm.conf`
- **Control requirement:** Configuration must explicitly enforce **`bind 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/redis/conf.d/crm.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

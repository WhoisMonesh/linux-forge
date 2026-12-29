# [Compliance Audit Finding] Redis Hardening: data (redis)

Internal security & reliability review raised finding **AUD-3953** for **Redis Hardening: data (redis)**.

- **Evidence path:** `/etc/redis/conf.d/data.conf`
- **Control requirement:** Configuration must explicitly enforce **`bind 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/redis/conf.d/data.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

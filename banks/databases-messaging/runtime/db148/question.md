# [Compliance Audit Finding] Redis Hardening: legal (redis)

Internal security & reliability review raised finding **AUD-4973** for **Redis Hardening: legal (redis)**.

- **Evidence path:** `/etc/redis/conf.d/legal.conf`
- **Control requirement:** Configuration must explicitly enforce **`bind 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/redis/conf.d/legal.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

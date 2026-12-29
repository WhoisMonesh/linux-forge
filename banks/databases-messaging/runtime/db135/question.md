# [Compliance Audit Finding] Redis Hardening: geo (redis)

Internal security & reliability review raised finding **AUD-9554** for **Redis Hardening: geo (redis)**.

- **Evidence path:** `/etc/redis/conf.d/geo.conf`
- **Control requirement:** Configuration must explicitly enforce **`bind 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/redis/conf.d/geo.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Redis Hardening: identity (redis)

Internal security & reliability review raised finding **AUD-1247** for **Redis Hardening: identity (redis)**.

- **Evidence path:** `/etc/redis/conf.d/identity.conf`
- **Control requirement:** Configuration must explicitly enforce **`bind 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/redis/conf.d/identity.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

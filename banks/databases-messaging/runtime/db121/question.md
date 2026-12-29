# [Compliance Audit Finding] Redis Hardening: docs (redis)

Internal security & reliability review raised finding **AUD-6490** for **Redis Hardening: docs (redis)**.

- **Evidence path:** `/etc/redis/conf.d/docs.conf`
- **Control requirement:** Configuration must explicitly enforce **`bind 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/redis/conf.d/docs.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

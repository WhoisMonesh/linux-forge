# [Compliance Audit Finding] Redis Hardening: fraud (redis)

Internal security & reliability review raised finding **AUD-4201** for **Redis Hardening: fraud (redis)**.

- **Evidence path:** `/etc/redis/conf.d/fraud.conf`
- **Control requirement:** Configuration must explicitly enforce **`bind 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/redis/conf.d/fraud.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

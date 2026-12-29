# [Compliance Audit Finding] Redis Hardening: jobs (redis)

Internal security & reliability review raised finding **AUD-7290** for **Redis Hardening: jobs (redis)**.

- **Evidence path:** `/etc/redis/conf.d/jobs.conf`
- **Control requirement:** Configuration must explicitly enforce **`bind 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/redis/conf.d/jobs.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Redis Hardening: graphql (redis)

Internal security & reliability review raised finding **AUD-7872** for **Redis Hardening: graphql (redis)**.

- **Evidence path:** `/etc/redis/conf.d/graphql.conf`
- **Control requirement:** Configuration must explicitly enforce **`bind 127.0.0.1`**.

**Acceptance Criteria:**
- Audit `/etc/redis/conf.d/graphql.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

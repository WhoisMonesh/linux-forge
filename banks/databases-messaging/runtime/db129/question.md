# [Change Request] Redis Hardening: finance (redis)

Production change ticket **CR-8765** requires bringing **`Redis Hardening: finance (redis)`** back into baseline compliance.

- **Target config:** `/etc/redis/conf.d/finance.conf`
- **Required state:** Must enforce **`bind 127.0.0.1`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/redis/conf.d/finance.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

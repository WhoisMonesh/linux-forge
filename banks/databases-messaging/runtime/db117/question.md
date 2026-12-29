# [Change Request] Redis Hardening: config (redis)

Production change ticket **CR-2484** requires bringing **`Redis Hardening: config (redis)`** back into baseline compliance.

- **Target config:** `/etc/redis/conf.d/config.conf`
- **Required state:** Must enforce **`bind 127.0.0.1`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/redis/conf.d/config.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

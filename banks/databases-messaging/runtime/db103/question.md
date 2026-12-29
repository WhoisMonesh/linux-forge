# [Change Request] Redis Hardening: analytics (redis)

Production change ticket **CR-6130** requires bringing **`Redis Hardening: analytics (redis)`** back into baseline compliance.

- **Target config:** `/etc/redis/conf.d/analytics.conf`
- **Required state:** Must enforce **`bind 127.0.0.1`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/redis/conf.d/analytics.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

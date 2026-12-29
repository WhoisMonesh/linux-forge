# [Change Request] Raise Open File Limits for redis

Production change ticket **CR-9401** requires bringing **`Raise Open File Limits for redis`** back into baseline compliance.

- **Target config:** `/etc/security/limits.d/redis.conf`
- **Required state:** Must enforce **`redis soft nofile 32768`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/security/limits.d/redis.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

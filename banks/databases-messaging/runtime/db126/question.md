# [Change Request] Redis Hardening: export (redis)

Production change ticket **CR-3029** requires bringing **`Redis Hardening: export (redis)`** back into baseline compliance.

- **Target config:** `/etc/redis/conf.d/export.conf`
- **Required state:** Must enforce **`bind 127.0.0.1`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/redis/conf.d/export.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

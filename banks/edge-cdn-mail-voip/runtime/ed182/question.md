# [Change Request] Squid ACL Policy: log (squid)

Production change ticket **CR-9723** requires bringing **`Squid ACL Policy: log (squid)`** back into baseline compliance.

- **Target config:** `/etc/squid/conf.d/log.conf`
- **Required state:** Must enforce **`allow_log`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/squid/conf.d/log.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

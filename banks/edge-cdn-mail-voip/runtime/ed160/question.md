# [Change Request] Squid ACL Policy: file (squid)

Production change ticket **CR-8249** requires bringing **`Squid ACL Policy: file (squid)`** back into baseline compliance.

- **Target config:** `/etc/squid/conf.d/file.conf`
- **Required state:** Must enforce **`allow_file`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/squid/conf.d/file.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

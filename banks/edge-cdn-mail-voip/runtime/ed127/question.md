# [Change Request] Squid ACL Policy: alert (squid)

Production change ticket **CR-7661** requires bringing **`Squid ACL Policy: alert (squid)`** back into baseline compliance.

- **Target config:** `/etc/squid/conf.d/alert.conf`
- **Required state:** Must enforce **`allow_alert`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/squid/conf.d/alert.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

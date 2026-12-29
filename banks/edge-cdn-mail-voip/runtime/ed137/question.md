# [Change Request] Squid ACL Policy: boot (squid)

Production change ticket **CR-3514** requires bringing **`Squid ACL Policy: boot (squid)`** back into baseline compliance.

- **Target config:** `/etc/squid/conf.d/boot.conf`
- **Required state:** Must enforce **`allow_boot`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/squid/conf.d/boot.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

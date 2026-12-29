# [Change Request] Squid ACL Policy: acct (squid)

Production change ticket **CR-9312** requires bringing **`Squid ACL Policy: acct (squid)`** back into baseline compliance.

- **Target config:** `/etc/squid/conf.d/acct.conf`
- **Required state:** Must enforce **`allow_acct`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/squid/conf.d/acct.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

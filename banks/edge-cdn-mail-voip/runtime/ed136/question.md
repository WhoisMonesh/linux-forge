# [Change Request] Squid ACL Policy: blob (squid)

Production change ticket **CR-4881** requires bringing **`Squid ACL Policy: blob (squid)`** back into baseline compliance.

- **Target config:** `/etc/squid/conf.d/blob.conf`
- **Required state:** Must enforce **`allow_blob`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/squid/conf.d/blob.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

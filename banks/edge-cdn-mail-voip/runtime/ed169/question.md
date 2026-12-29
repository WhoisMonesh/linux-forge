# [Change Request] Squid ACL Policy: grpc (squid)

Production change ticket **CR-7894** requires bringing **`Squid ACL Policy: grpc (squid)`** back into baseline compliance.

- **Target config:** `/etc/squid/conf.d/grpc.conf`
- **Required state:** Must enforce **`allow_grpc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/squid/conf.d/grpc.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

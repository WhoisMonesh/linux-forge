# [Change Request] Squid ACL Policy: edge (squid)

Production change ticket **CR-2944** requires bringing **`Squid ACL Policy: edge (squid)`** back into baseline compliance.

- **Target config:** `/etc/squid/conf.d/edge.conf`
- **Required state:** Must enforce **`allow_edge`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/squid/conf.d/edge.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

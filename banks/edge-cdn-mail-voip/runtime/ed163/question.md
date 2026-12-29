# [Change Request] Squid ACL Policy: flow (squid)

Production change ticket **CR-8428** requires bringing **`Squid ACL Policy: flow (squid)`** back into baseline compliance.

- **Target config:** `/etc/squid/conf.d/flow.conf`
- **Required state:** Must enforce **`allow_flow`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/squid/conf.d/flow.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

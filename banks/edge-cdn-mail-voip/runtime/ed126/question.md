# [Change Request] Squid ACL Policy: adm (squid)

Production change ticket **CR-5062** requires bringing **`Squid ACL Policy: adm (squid)`** back into baseline compliance.

- **Target config:** `/etc/squid/conf.d/adm.conf`
- **Required state:** Must enforce **`allow_adm`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/squid/conf.d/adm.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

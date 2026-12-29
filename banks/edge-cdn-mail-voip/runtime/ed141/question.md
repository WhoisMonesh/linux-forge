# [Change Request] Squid ACL Policy: cart (squid)

Production change ticket **CR-5140** requires bringing **`Squid ACL Policy: cart (squid)`** back into baseline compliance.

- **Target config:** `/etc/squid/conf.d/cart.conf`
- **Required state:** Must enforce **`allow_cart`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/squid/conf.d/cart.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

# [Change Request] Keepalived VRRP HA Block for legacy

Production change ticket **CR-1595** requires bringing **`Keepalived VRRP HA Block for legacy`** back into baseline compliance.

- **Target config:** `/etc/keepalived/conf.d/legacy.conf`
- **Required state:** Must enforce **`10.60.43.254`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keepalived/conf.d/legacy.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

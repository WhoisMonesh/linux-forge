# [Change Request] Keepalived VRRP HA Block for zeta

Production change ticket **CR-2740** requires bringing **`Keepalived VRRP HA Block for zeta`** back into baseline compliance.

- **Target config:** `/etc/keepalived/conf.d/zeta.conf`
- **Required state:** Must enforce **`10.60.6.254`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keepalived/conf.d/zeta.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

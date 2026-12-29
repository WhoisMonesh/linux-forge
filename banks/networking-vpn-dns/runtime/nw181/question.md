# [Change Request] Keepalived VRRP HA Block for alpha

Production change ticket **CR-2489** requires bringing **`Keepalived VRRP HA Block for alpha`** back into baseline compliance.

- **Target config:** `/etc/keepalived/conf.d/alpha.conf`
- **Required state:** Must enforce **`10.60.1.254`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keepalived/conf.d/alpha.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

# [Change Request] Keepalived VRRP HA Block for omega

Production change ticket **CR-4248** requires bringing **`Keepalived VRRP HA Block for omega`** back into baseline compliance.

- **Target config:** `/etc/keepalived/conf.d/omega.conf`
- **Required state:** Must enforce **`10.60.8.254`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keepalived/conf.d/omega.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

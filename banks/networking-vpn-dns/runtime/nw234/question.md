# [Change Request] Keepalived VRRP HA Block for nova

Production change ticket **CR-7784** requires bringing **`Keepalived VRRP HA Block for nova`** back into baseline compliance.

- **Target config:** `/etc/keepalived/conf.d/nova.conf`
- **Required state:** Must enforce **`10.60.54.254`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keepalived/conf.d/nova.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

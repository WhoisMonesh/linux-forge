# [Change Request] Keepalived VRRP HA Block for nexus

Production change ticket **CR-6431** requires bringing **`Keepalived VRRP HA Block for nexus`** back into baseline compliance.

- **Target config:** `/etc/keepalived/conf.d/nexus.conf`
- **Required state:** Must enforce **`10.60.51.254`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/keepalived/conf.d/nexus.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

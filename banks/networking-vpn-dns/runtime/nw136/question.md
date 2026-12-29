# [Change Request] WireGuard VPN Tunnel Config for cloud

Production change ticket **CR-2012** requires bringing **`WireGuard VPN Tunnel Config for cloud`** back into baseline compliance.

- **Target config:** `/etc/wireguard/wg-cloud.conf`
- **Required state:** Must enforce **`ListenPort = 51835`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/wireguard/wg-cloud.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

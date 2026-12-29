# [Change Request] WireGuard VPN Tunnel Config for origin

Production change ticket **CR-9521** requires bringing **`WireGuard VPN Tunnel Config for origin`** back into baseline compliance.

- **Target config:** `/etc/wireguard/wg-origin.conf`
- **Required state:** Must enforce **`ListenPort = 51877`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/wireguard/wg-origin.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

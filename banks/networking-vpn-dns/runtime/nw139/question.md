# [Change Request] WireGuard VPN Tunnel Config for core

Production change ticket **CR-5435** requires bringing **`WireGuard VPN Tunnel Config for core`** back into baseline compliance.

- **Target config:** `/etc/wireguard/wg-core.conf`
- **Required state:** Must enforce **`ListenPort = 51838`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/wireguard/wg-core.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

# [Change Request] WireGuard VPN Tunnel Config for jet

Production change ticket **CR-8856** requires bringing **`WireGuard VPN Tunnel Config for jet`** back into baseline compliance.

- **Target config:** `/etc/wireguard/wg-jet.conf`
- **Required state:** Must enforce **`ListenPort = 51857`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/wireguard/wg-jet.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

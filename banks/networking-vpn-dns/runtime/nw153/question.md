# [Change Request] WireGuard VPN Tunnel Config for harbor

Production change ticket **CR-7823** requires bringing **`WireGuard VPN Tunnel Config for harbor`** back into baseline compliance.

- **Target config:** `/etc/wireguard/wg-harbor.conf`
- **Required state:** Must enforce **`ListenPort = 51852`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/wireguard/wg-harbor.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

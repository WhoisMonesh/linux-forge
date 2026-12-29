# [Change Request] WireGuard VPN Tunnel Config for granite

Production change ticket **CR-2719** requires bringing **`WireGuard VPN Tunnel Config for granite`** back into baseline compliance.

- **Target config:** `/etc/wireguard/wg-granite.conf`
- **Required state:** Must enforce **`ListenPort = 51851`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/wireguard/wg-granite.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

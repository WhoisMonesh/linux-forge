# [Change Request] WireGuard VPN Tunnel Config for drift

Production change ticket **CR-9336** requires bringing **`WireGuard VPN Tunnel Config for drift`** back into baseline compliance.

- **Target config:** `/etc/wireguard/wg-drift.conf`
- **Required state:** Must enforce **`ListenPort = 51840`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/wireguard/wg-drift.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

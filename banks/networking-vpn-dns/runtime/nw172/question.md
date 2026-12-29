# [Change Request] WireGuard VPN Tunnel Config for nimbus

Production change ticket **CR-2670** requires bringing **`WireGuard VPN Tunnel Config for nimbus`** back into baseline compliance.

- **Target config:** `/etc/wireguard/wg-nimbus.conf`
- **Required state:** Must enforce **`ListenPort = 51871`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/wireguard/wg-nimbus.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

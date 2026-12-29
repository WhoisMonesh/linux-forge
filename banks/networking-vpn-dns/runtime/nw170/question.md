# [Change Request] WireGuard VPN Tunnel Config for meteor

Production change ticket **CR-1532** requires bringing **`WireGuard VPN Tunnel Config for meteor`** back into baseline compliance.

- **Target config:** `/etc/wireguard/wg-meteor.conf`
- **Required state:** Must enforce **`ListenPort = 51869`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/wireguard/wg-meteor.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

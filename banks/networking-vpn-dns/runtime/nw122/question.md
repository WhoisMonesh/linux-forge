# [Change Request] WireGuard VPN Tunnel Config for beta

Production change ticket **CR-6226** requires bringing **`WireGuard VPN Tunnel Config for beta`** back into baseline compliance.

- **Target config:** `/etc/wireguard/wg-beta.conf`
- **Required state:** Must enforce **`ListenPort = 51821`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/wireguard/wg-beta.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

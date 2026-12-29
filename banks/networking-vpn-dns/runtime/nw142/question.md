# [Change Request] WireGuard VPN Tunnel Config for echo

Production change ticket **CR-8486** requires bringing **`WireGuard VPN Tunnel Config for echo`** back into baseline compliance.

- **Target config:** `/etc/wireguard/wg-echo.conf`
- **Required state:** Must enforce **`ListenPort = 51841`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/wireguard/wg-echo.conf` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

# [Compliance Audit Finding] WireGuard VPN Tunnel Config for iron

Internal security & reliability review raised finding **AUD-3662** for **WireGuard VPN Tunnel Config for iron**.

- **Evidence path:** `/etc/wireguard/wg-iron.conf`
- **Control requirement:** Configuration must explicitly enforce **`ListenPort = 51855`**.

**Acceptance Criteria:**
- Audit `/etc/wireguard/wg-iron.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

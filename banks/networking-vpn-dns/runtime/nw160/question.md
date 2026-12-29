# [Compliance Audit Finding] WireGuard VPN Tunnel Config for kite

Internal security & reliability review raised finding **AUD-9038** for **WireGuard VPN Tunnel Config for kite**.

- **Evidence path:** `/etc/wireguard/wg-kite.conf`
- **Control requirement:** Configuration must explicitly enforce **`ListenPort = 51859`**.

**Acceptance Criteria:**
- Audit `/etc/wireguard/wg-kite.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

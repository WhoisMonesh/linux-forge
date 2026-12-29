# [Compliance Audit Finding] WireGuard VPN Tunnel Config for omega

Internal security & reliability review raised finding **AUD-4436** for **WireGuard VPN Tunnel Config for omega**.

- **Evidence path:** `/etc/wireguard/wg-omega.conf`
- **Control requirement:** Configuration must explicitly enforce **`ListenPort = 51827`**.

**Acceptance Criteria:**
- Audit `/etc/wireguard/wg-omega.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] WireGuard VPN Tunnel Config for falcon

Internal security & reliability review raised finding **AUD-3833** for **WireGuard VPN Tunnel Config for falcon**.

- **Evidence path:** `/etc/wireguard/wg-falcon.conf`
- **Control requirement:** Configuration must explicitly enforce **`ListenPort = 51844`**.

**Acceptance Criteria:**
- Audit `/etc/wireguard/wg-falcon.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] WireGuard VPN Tunnel Config for peak

Internal security & reliability review raised finding **AUD-6632** for **WireGuard VPN Tunnel Config for peak**.

- **Evidence path:** `/etc/wireguard/wg-peak.conf`
- **Control requirement:** Configuration must explicitly enforce **`ListenPort = 51879`**.

**Acceptance Criteria:**
- Audit `/etc/wireguard/wg-peak.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

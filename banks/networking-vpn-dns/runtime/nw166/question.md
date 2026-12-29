# [Compliance Audit Finding] WireGuard VPN Tunnel Config for matrix

Internal security & reliability review raised finding **AUD-4827** for **WireGuard VPN Tunnel Config for matrix**.

- **Evidence path:** `/etc/wireguard/wg-matrix.conf`
- **Control requirement:** Configuration must explicitly enforce **`ListenPort = 51865`**.

**Acceptance Criteria:**
- Audit `/etc/wireguard/wg-matrix.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

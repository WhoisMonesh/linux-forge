# [Compliance Audit Finding] WireGuard VPN Tunnel Config for lattice

Internal security & reliability review raised finding **AUD-3446** for **WireGuard VPN Tunnel Config for lattice**.

- **Evidence path:** `/etc/wireguard/wg-lattice.conf`
- **Control requirement:** Configuration must explicitly enforce **`ListenPort = 51861`**.

**Acceptance Criteria:**
- Audit `/etc/wireguard/wg-lattice.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

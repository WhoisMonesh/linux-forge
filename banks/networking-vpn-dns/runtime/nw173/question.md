# [Compliance Audit Finding] WireGuard VPN Tunnel Config for node

Internal security & reliability review raised finding **AUD-9958** for **WireGuard VPN Tunnel Config for node**.

- **Evidence path:** `/etc/wireguard/wg-node.conf`
- **Control requirement:** Configuration must explicitly enforce **`ListenPort = 51872`**.

**Acceptance Criteria:**
- Audit `/etc/wireguard/wg-node.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

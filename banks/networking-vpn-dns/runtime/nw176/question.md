# [Compliance Audit Finding] WireGuard VPN Tunnel Config for onyx

Internal security & reliability review raised finding **AUD-4192** for **WireGuard VPN Tunnel Config for onyx**.

- **Evidence path:** `/etc/wireguard/wg-onyx.conf`
- **Control requirement:** Configuration must explicitly enforce **`ListenPort = 51875`**.

**Acceptance Criteria:**
- Audit `/etc/wireguard/wg-onyx.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

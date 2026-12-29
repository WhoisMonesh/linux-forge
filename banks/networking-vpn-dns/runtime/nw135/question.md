# [Compliance Audit Finding] WireGuard VPN Tunnel Config for cipher

Internal security & reliability review raised finding **AUD-5859** for **WireGuard VPN Tunnel Config for cipher**.

- **Evidence path:** `/etc/wireguard/wg-cipher.conf`
- **Control requirement:** Configuration must explicitly enforce **`ListenPort = 51834`**.

**Acceptance Criteria:**
- Audit `/etc/wireguard/wg-cipher.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

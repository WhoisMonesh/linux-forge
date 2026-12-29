# [Compliance Audit Finding] WireGuard VPN Tunnel Config for delta

Internal security & reliability review raised finding **AUD-6205** for **WireGuard VPN Tunnel Config for delta**.

- **Evidence path:** `/etc/wireguard/wg-delta.conf`
- **Control requirement:** Configuration must explicitly enforce **`ListenPort = 51823`**.

**Acceptance Criteria:**
- Audit `/etc/wireguard/wg-delta.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

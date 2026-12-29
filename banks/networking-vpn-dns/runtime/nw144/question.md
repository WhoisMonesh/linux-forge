# [Compliance Audit Finding] WireGuard VPN Tunnel Config for ember

Internal security & reliability review raised finding **AUD-1961** for **WireGuard VPN Tunnel Config for ember**.

- **Evidence path:** `/etc/wireguard/wg-ember.conf`
- **Control requirement:** Configuration must explicitly enforce **`ListenPort = 51843`**.

**Acceptance Criteria:**
- Audit `/etc/wireguard/wg-ember.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

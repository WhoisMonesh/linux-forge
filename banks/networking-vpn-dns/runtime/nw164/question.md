# [Compliance Audit Finding] WireGuard VPN Tunnel Config for lens

Internal security & reliability review raised finding **AUD-2714** for **WireGuard VPN Tunnel Config for lens**.

- **Evidence path:** `/etc/wireguard/wg-lens.conf`
- **Control requirement:** Configuration must explicitly enforce **`ListenPort = 51863`**.

**Acceptance Criteria:**
- Audit `/etc/wireguard/wg-lens.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

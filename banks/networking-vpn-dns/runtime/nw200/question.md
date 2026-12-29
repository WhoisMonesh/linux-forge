# [Compliance Audit Finding] Keepalived VRRP HA Block for crown

Internal security & reliability review raised finding **AUD-9693** for **Keepalived VRRP HA Block for crown**.

- **Evidence path:** `/etc/keepalived/conf.d/crown.conf`
- **Control requirement:** Configuration must explicitly enforce **`10.60.20.254`**.

**Acceptance Criteria:**
- Audit `/etc/keepalived/conf.d/crown.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Keepalived VRRP HA Block for lunar

Internal security & reliability review raised finding **AUD-8934** for **Keepalived VRRP HA Block for lunar**.

- **Evidence path:** `/etc/keepalived/conf.d/lunar.conf`
- **Control requirement:** Configuration must explicitly enforce **`10.60.45.254`**.

**Acceptance Criteria:**
- Audit `/etc/keepalived/conf.d/lunar.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

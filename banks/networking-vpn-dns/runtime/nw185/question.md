# [Compliance Audit Finding] Keepalived VRRP HA Block for epsilon

Internal security & reliability review raised finding **AUD-5357** for **Keepalived VRRP HA Block for epsilon**.

- **Evidence path:** `/etc/keepalived/conf.d/epsilon.conf`
- **Control requirement:** Configuration must explicitly enforce **`10.60.5.254`**.

**Acceptance Criteria:**
- Audit `/etc/keepalived/conf.d/epsilon.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Systemd .socket Unit: crm (socket)

Internal security & reliability review raised finding **AUD-3685** for **Systemd .socket Unit: crm (socket)**.

- **Evidence path:** `/etc/systemd/system/sock-crm.socket`
- **Control requirement:** Configuration must explicitly enforce **`ListenStream=9424`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/sock-crm.socket`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

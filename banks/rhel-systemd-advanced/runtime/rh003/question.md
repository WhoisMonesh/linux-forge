# [Compliance Audit Finding] Systemd .socket Unit: alert (socket)

Internal security & reliability review raised finding **AUD-4979** for **Systemd .socket Unit: alert (socket)**.

- **Evidence path:** `/etc/systemd/system/sock-alert.socket`
- **Control requirement:** Configuration must explicitly enforce **`ListenStream=9402`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/sock-alert.socket`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Systemd .socket Unit: map (socket)

Internal security & reliability review raised finding **AUD-2510** for **Systemd .socket Unit: map (socket)**.

- **Evidence path:** `/etc/systemd/system/sock-map.socket`
- **Control requirement:** Configuration must explicitly enforce **`ListenStream=9459`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/sock-map.socket`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

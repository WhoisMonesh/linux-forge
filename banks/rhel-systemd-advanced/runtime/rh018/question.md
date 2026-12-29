# [Compliance Audit Finding] Systemd .socket Unit: cdn (socket)

Internal security & reliability review raised finding **AUD-8457** for **Systemd .socket Unit: cdn (socket)**.

- **Evidence path:** `/etc/systemd/system/sock-cdn.socket`
- **Control requirement:** Configuration must explicitly enforce **`ListenStream=9417`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/sock-cdn.socket`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

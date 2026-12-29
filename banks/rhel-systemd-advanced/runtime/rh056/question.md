# [Compliance Audit Finding] Systemd .socket Unit: key (socket)

Internal security & reliability review raised finding **AUD-4824** for **Systemd .socket Unit: key (socket)**.

- **Evidence path:** `/etc/systemd/system/sock-key.socket`
- **Control requirement:** Configuration must explicitly enforce **`ListenStream=9455`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/sock-key.socket`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

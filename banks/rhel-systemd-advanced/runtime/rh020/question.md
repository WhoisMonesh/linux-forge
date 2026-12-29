# [Compliance Audit Finding] Systemd .socket Unit: chat (socket)

Internal security & reliability review raised finding **AUD-3227** for **Systemd .socket Unit: chat (socket)**.

- **Evidence path:** `/etc/systemd/system/sock-chat.socket`
- **Control requirement:** Configuration must explicitly enforce **`ListenStream=9419`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/sock-chat.socket`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Systemd .socket Unit: hr (socket)

Internal security & reliability review raised finding **AUD-8613** for **Systemd .socket Unit: hr (socket)**.

- **Evidence path:** `/etc/systemd/system/sock-hr.socket`
- **Control requirement:** Configuration must explicitly enforce **`ListenStream=9448`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/sock-hr.socket`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

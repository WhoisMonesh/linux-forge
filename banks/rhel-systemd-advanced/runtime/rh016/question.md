# [Compliance Audit Finding] Systemd .socket Unit: calc (socket)

Internal security & reliability review raised finding **AUD-6876** for **Systemd .socket Unit: calc (socket)**.

- **Evidence path:** `/etc/systemd/system/sock-calc.socket`
- **Control requirement:** Configuration must explicitly enforce **`ListenStream=9415`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/sock-calc.socket`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

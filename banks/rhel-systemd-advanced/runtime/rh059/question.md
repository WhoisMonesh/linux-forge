# [Compliance Audit Finding] Systemd .socket Unit: mail (socket)

Internal security & reliability review raised finding **AUD-8143** for **Systemd .socket Unit: mail (socket)**.

- **Evidence path:** `/etc/systemd/system/sock-mail.socket`
- **Control requirement:** Configuration must explicitly enforce **`ListenStream=9458`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/sock-mail.socket`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

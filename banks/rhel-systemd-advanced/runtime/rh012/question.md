# [Compliance Audit Finding] Systemd .socket Unit: blob (socket)

Internal security & reliability review raised finding **AUD-7749** for **Systemd .socket Unit: blob (socket)**.

- **Evidence path:** `/etc/systemd/system/sock-blob.socket`
- **Control requirement:** Configuration must explicitly enforce **`ListenStream=9411`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/sock-blob.socket`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

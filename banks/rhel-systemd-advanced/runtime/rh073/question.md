# [Compliance Audit Finding] Systemd .path Unit: bill (path)

Internal security & reliability review raised finding **AUD-5212** for **Systemd .path Unit: bill (path)**.

- **Evidence path:** `/etc/systemd/system/watch-bill.path`
- **Control requirement:** Configuration must explicitly enforce **`PathChanged=/opt/watch/bill`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/watch-bill.path`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

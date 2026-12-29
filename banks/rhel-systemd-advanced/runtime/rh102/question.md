# [Compliance Audit Finding] Systemd .path Unit: form (path)

Internal security & reliability review raised finding **AUD-2734** for **Systemd .path Unit: form (path)**.

- **Evidence path:** `/etc/systemd/system/watch-form.path`
- **Control requirement:** Configuration must explicitly enforce **`PathChanged=/opt/watch/form`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/watch-form.path`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

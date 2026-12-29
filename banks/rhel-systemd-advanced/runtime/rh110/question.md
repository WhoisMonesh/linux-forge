# [Compliance Audit Finding] Systemd .path Unit: hook (path)

Internal security & reliability review raised finding **AUD-6923** for **Systemd .path Unit: hook (path)**.

- **Evidence path:** `/etc/systemd/system/watch-hook.path`
- **Control requirement:** Configuration must explicitly enforce **`PathChanged=/opt/watch/hook`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/watch-hook.path`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

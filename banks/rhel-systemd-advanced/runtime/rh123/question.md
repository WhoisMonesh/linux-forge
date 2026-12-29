# [Compliance Audit Finding] Systemd .path Unit: mesh (path)

Internal security & reliability review raised finding **AUD-6218** for **Systemd .path Unit: mesh (path)**.

- **Evidence path:** `/etc/systemd/system/watch-mesh.path`
- **Control requirement:** Configuration must explicitly enforce **`PathChanged=/opt/watch/mesh`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/watch-mesh.path`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Systemd .path Unit: iam (path)

Internal security & reliability review raised finding **AUD-1830** for **Systemd .path Unit: iam (path)**.

- **Evidence path:** `/etc/systemd/system/watch-iam.path`
- **Control requirement:** Configuration must explicitly enforce **`PathChanged=/opt/watch/iam`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/watch-iam.path`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

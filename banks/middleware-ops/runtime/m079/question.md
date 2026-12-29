# [Compliance Audit Finding] Cap Systemd Journal Disk Usage

Internal security & reliability review raised finding **AUD-1052** for **Cap Systemd Journal Disk Usage**.

- **Evidence path:** `/etc/systemd/journald.conf.d/size.conf`
- **Control requirement:** Configuration must explicitly enforce **`SystemMaxUse=500M`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/journald.conf.d/size.conf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

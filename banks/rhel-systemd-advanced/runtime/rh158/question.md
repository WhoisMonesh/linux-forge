# [Compliance Audit Finding] Systemd .slice Cgroup: exp (slice)

Internal security & reliability review raised finding **AUD-2410** for **Systemd .slice Cgroup: exp (slice)**.

- **Evidence path:** `/etc/systemd/system/app-exp.slice`
- **Control requirement:** Configuration must explicitly enforce **`Description=Slice exp`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/app-exp.slice`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Systemd .slice Cgroup: data (slice)

Internal security & reliability review raised finding **AUD-2477** for **Systemd .slice Cgroup: data (slice)**.

- **Evidence path:** `/etc/systemd/system/app-data.slice`
- **Control requirement:** Configuration must explicitly enforce **`Description=Slice data`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/app-data.slice`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Systemd .slice Cgroup: arch (slice)

Internal security & reliability review raised finding **AUD-6927** for **Systemd .slice Cgroup: arch (slice)**.

- **Evidence path:** `/etc/systemd/system/app-arch.slice`
- **Control requirement:** Configuration must explicitly enforce **`Description=Slice arch`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/app-arch.slice`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

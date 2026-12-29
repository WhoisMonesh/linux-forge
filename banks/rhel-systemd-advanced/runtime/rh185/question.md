# [Compliance Audit Finding] Systemd .slice Cgroup: mesh (slice)

Internal security & reliability review raised finding **AUD-8032** for **Systemd .slice Cgroup: mesh (slice)**.

- **Evidence path:** `/etc/systemd/system/app-mesh.slice`
- **Control requirement:** Configuration must explicitly enforce **`Description=Slice mesh`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/app-mesh.slice`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

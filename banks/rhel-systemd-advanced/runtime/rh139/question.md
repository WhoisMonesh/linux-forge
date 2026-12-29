# [Compliance Audit Finding] Systemd .slice Cgroup: cache (slice)

Internal security & reliability review raised finding **AUD-3274** for **Systemd .slice Cgroup: cache (slice)**.

- **Evidence path:** `/etc/systemd/system/app-cache.slice`
- **Control requirement:** Configuration must explicitly enforce **`Description=Slice cache`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/app-cache.slice`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

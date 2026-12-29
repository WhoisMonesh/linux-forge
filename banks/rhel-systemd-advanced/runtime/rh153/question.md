# [Compliance Audit Finding] Systemd .slice Cgroup: dns (slice)

Internal security & reliability review raised finding **AUD-7993** for **Systemd .slice Cgroup: dns (slice)**.

- **Evidence path:** `/etc/systemd/system/app-dns.slice`
- **Control requirement:** Configuration must explicitly enforce **`Description=Slice dns`**.

**Acceptance Criteria:**
- Audit `/etc/systemd/system/app-dns.slice`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

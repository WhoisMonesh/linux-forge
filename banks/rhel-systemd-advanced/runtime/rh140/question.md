# [Change Request] Systemd .slice Cgroup: calc (slice)

Production change ticket **CR-6094** requires bringing **`Systemd .slice Cgroup: calc (slice)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/app-calc.slice`
- **Required state:** Must enforce **`Description=Slice calc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/app-calc.slice` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

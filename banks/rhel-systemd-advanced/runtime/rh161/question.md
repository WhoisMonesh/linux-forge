# [Change Request] Systemd .slice Cgroup: fin (slice)

Production change ticket **CR-5742** requires bringing **`Systemd .slice Cgroup: fin (slice)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/app-fin.slice`
- **Required state:** Must enforce **`Description=Slice fin`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/app-fin.slice` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

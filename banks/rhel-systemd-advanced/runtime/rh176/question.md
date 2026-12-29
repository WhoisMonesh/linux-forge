# [Change Request] Systemd .slice Cgroup: img (slice)

Production change ticket **CR-5551** requires bringing **`Systemd .slice Cgroup: img (slice)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/app-img.slice`
- **Required state:** Must enforce **`Description=Slice img`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/app-img.slice` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

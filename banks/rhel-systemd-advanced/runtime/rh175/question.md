# [Change Request] Systemd .slice Cgroup: idx (slice)

Production change ticket **CR-3691** requires bringing **`Systemd .slice Cgroup: idx (slice)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/app-idx.slice`
- **Required state:** Must enforce **`Description=Slice idx`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/app-idx.slice` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

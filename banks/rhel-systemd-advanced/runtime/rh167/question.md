# [Change Request] Systemd .slice Cgroup: git (slice)

Production change ticket **CR-8663** requires bringing **`Systemd .slice Cgroup: git (slice)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/app-git.slice`
- **Required state:** Must enforce **`Description=Slice git`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/app-git.slice` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

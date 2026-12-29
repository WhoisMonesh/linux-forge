# [Change Request] Systemd .slice Cgroup: ing (slice)

Production change ticket **CR-7395** requires bringing **`Systemd .slice Cgroup: ing (slice)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/app-ing.slice`
- **Required state:** Must enforce **`Description=Slice ing`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/app-ing.slice` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

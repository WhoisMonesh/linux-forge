# [Change Request] Systemd .path Unit: idx (path)

Production change ticket **CR-2638** requires bringing **`Systemd .path Unit: idx (path)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/watch-idx.path`
- **Required state:** Must enforce **`PathChanged=/opt/watch/idx`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/watch-idx.path` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

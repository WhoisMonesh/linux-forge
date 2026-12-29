# [Change Request] Systemd .path Unit: boot (path)

Production change ticket **CR-9878** requires bringing **`Systemd .path Unit: boot (path)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/watch-boot.path`
- **Required state:** Must enforce **`PathChanged=/opt/watch/boot`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/watch-boot.path` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

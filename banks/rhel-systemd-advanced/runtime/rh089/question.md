# [Change Request] Systemd .path Unit: data (path)

Production change ticket **CR-3391** requires bringing **`Systemd .path Unit: data (path)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/watch-data.path`
- **Required state:** Must enforce **`PathChanged=/opt/watch/data`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/watch-data.path` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

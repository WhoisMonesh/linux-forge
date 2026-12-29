# [Change Request] Systemd .path Unit: alert (path)

Production change ticket **CR-1151** requires bringing **`Systemd .path Unit: alert (path)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/watch-alert.path`
- **Required state:** Must enforce **`PathChanged=/opt/watch/alert`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/watch-alert.path` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

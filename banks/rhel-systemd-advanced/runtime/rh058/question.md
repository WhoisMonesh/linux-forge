# [Change Request] Systemd .socket Unit: log (socket)

Production change ticket **CR-7903** requires bringing **`Systemd .socket Unit: log (socket)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/sock-log.socket`
- **Required state:** Must enforce **`ListenStream=9457`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/sock-log.socket` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

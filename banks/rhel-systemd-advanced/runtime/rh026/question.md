# [Change Request] Systemd .socket Unit: cron (socket)

Production change ticket **CR-1287** requires bringing **`Systemd .socket Unit: cron (socket)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/sock-cron.socket`
- **Required state:** Must enforce **`ListenStream=9425`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/sock-cron.socket` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

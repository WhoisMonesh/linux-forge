# [Change Request] Systemd .socket Unit: ci (socket)

Production change ticket **CR-9864** requires bringing **`Systemd .socket Unit: ci (socket)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/sock-ci.socket`
- **Required state:** Must enforce **`ListenStream=9420`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/sock-ci.socket` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

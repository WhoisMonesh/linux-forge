# [Change Request] Systemd .socket Unit: cms (socket)

Production change ticket **CR-6823** requires bringing **`Systemd .socket Unit: cms (socket)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/sock-cms.socket`
- **Required state:** Must enforce **`ListenStream=9422`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/sock-cms.socket` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

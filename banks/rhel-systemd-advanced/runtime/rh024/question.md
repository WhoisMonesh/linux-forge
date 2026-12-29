# [Change Request] Systemd .socket Unit: core (socket)

Production change ticket **CR-1275** requires bringing **`Systemd .socket Unit: core (socket)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/sock-core.socket`
- **Required state:** Must enforce **`ListenStream=9423`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/sock-core.socket` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

# [Change Request] Systemd .socket Unit: bill (socket)

Production change ticket **CR-5951** requires bringing **`Systemd .socket Unit: bill (socket)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/sock-bill.socket`
- **Required state:** Must enforce **`ListenStream=9410`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/sock-bill.socket` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

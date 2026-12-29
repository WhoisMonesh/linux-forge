# [Change Request] Systemd .socket Unit: iam (socket)

Production change ticket **CR-2865** requires bringing **`Systemd .socket Unit: iam (socket)`** back into baseline compliance.

- **Target config:** `/etc/systemd/system/sock-iam.socket`
- **Required state:** Must enforce **`ListenStream=9449`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/systemd/system/sock-iam.socket` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

# [Change Request] udev Device Rule: app (udev)

Production change ticket **CR-4886** requires bringing **`udev Device Rule: app (udev)`** back into baseline compliance.

- **Target config:** `/etc/udev/rules.d/99-app.rules`
- **Required state:** Must enforce **`ID_SERIAL}=="app"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/udev/rules.d/99-app.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

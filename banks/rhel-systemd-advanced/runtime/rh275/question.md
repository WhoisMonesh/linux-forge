# [Change Request] udev Device Rule: data (udev)

Production change ticket **CR-4259** requires bringing **`udev Device Rule: data (udev)`** back into baseline compliance.

- **Target config:** `/etc/udev/rules.d/99-data.rules`
- **Required state:** Must enforce **`ID_SERIAL}=="data"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/udev/rules.d/99-data.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

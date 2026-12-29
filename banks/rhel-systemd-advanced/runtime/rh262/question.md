# [Change Request] udev Device Rule: bus (udev)

Production change ticket **CR-9443** requires bringing **`udev Device Rule: bus (udev)`** back into baseline compliance.

- **Target config:** `/etc/udev/rules.d/99-bus.rules`
- **Required state:** Must enforce **`ID_SERIAL}=="bus"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/udev/rules.d/99-bus.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

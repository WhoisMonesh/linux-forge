# [Change Request] udev Device Rule: cli (udev)

Production change ticket **CR-1426** requires bringing **`udev Device Rule: cli (udev)`** back into baseline compliance.

- **Target config:** `/etc/udev/rules.d/99-cli.rules`
- **Required state:** Must enforce **`ID_SERIAL}=="cli"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/udev/rules.d/99-cli.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

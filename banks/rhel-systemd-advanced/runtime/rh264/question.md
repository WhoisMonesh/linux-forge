# [Change Request] udev Device Rule: calc (udev)

Production change ticket **CR-8172** requires bringing **`udev Device Rule: calc (udev)`** back into baseline compliance.

- **Target config:** `/etc/udev/rules.d/99-calc.rules`
- **Required state:** Must enforce **`ID_SERIAL}=="calc"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/udev/rules.d/99-calc.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

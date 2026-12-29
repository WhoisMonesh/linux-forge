# [Change Request] udev Device Rule: batch (udev)

Production change ticket **CR-6186** requires bringing **`udev Device Rule: batch (udev)`** back into baseline compliance.

- **Target config:** `/etc/udev/rules.d/99-batch.rules`
- **Required state:** Must enforce **`ID_SERIAL}=="batch"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/udev/rules.d/99-batch.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

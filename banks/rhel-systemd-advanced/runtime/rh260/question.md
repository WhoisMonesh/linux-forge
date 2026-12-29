# [Change Request] udev Device Rule: blob (udev)

Production change ticket **CR-3654** requires bringing **`udev Device Rule: blob (udev)`** back into baseline compliance.

- **Target config:** `/etc/udev/rules.d/99-blob.rules`
- **Required state:** Must enforce **`ID_SERIAL}=="blob"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/udev/rules.d/99-blob.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

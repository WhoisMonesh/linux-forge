# [Change Request] udev Device Rule: chat (udev)

Production change ticket **CR-4655** requires bringing **`udev Device Rule: chat (udev)`** back into baseline compliance.

- **Target config:** `/etc/udev/rules.d/99-chat.rules`
- **Required state:** Must enforce **`ID_SERIAL}=="chat"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/udev/rules.d/99-chat.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

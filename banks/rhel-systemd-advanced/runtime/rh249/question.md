# [Change Request] udev Device Rule: acct (udev)

Production change ticket **CR-3905** requires bringing **`udev Device Rule: acct (udev)`** back into baseline compliance.

- **Target config:** `/etc/udev/rules.d/99-acct.rules`
- **Required state:** Must enforce **`ID_SERIAL}=="acct"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/udev/rules.d/99-acct.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

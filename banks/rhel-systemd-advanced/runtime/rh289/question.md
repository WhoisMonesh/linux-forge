# [Change Request] udev Device Rule: fw (udev)

Production change ticket **CR-5725** requires bringing **`udev Device Rule: fw (udev)`** back into baseline compliance.

- **Target config:** `/etc/udev/rules.d/99-fw.rules`
- **Required state:** Must enforce **`ID_SERIAL}=="fw"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/udev/rules.d/99-fw.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

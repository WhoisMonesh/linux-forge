# [Change Request] udev Device Rule: meta (udev)

Production change ticket **CR-7269** requires bringing **`udev Device Rule: meta (udev)`** back into baseline compliance.

- **Target config:** `/etc/udev/rules.d/99-meta.rules`
- **Required state:** Must enforce **`ID_SERIAL}=="meta"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/udev/rules.d/99-meta.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

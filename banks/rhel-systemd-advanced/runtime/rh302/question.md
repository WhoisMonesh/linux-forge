# [Change Request] udev Device Rule: inv (udev)

Production change ticket **CR-8117** requires bringing **`udev Device Rule: inv (udev)`** back into baseline compliance.

- **Target config:** `/etc/udev/rules.d/99-inv.rules`
- **Required state:** Must enforce **`ID_SERIAL}=="inv"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/udev/rules.d/99-inv.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

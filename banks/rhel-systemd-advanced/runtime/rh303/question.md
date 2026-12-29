# [Change Request] udev Device Rule: job (udev)

Production change ticket **CR-9676** requires bringing **`udev Device Rule: job (udev)`** back into baseline compliance.

- **Target config:** `/etc/udev/rules.d/99-job.rules`
- **Required state:** Must enforce **`ID_SERIAL}=="job"`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/udev/rules.d/99-job.rules` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

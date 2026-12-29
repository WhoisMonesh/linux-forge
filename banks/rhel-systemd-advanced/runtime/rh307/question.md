# [Compliance Audit Finding] udev Device Rule: mail (udev)

Internal security & reliability review raised finding **AUD-8486** for **udev Device Rule: mail (udev)**.

- **Evidence path:** `/etc/udev/rules.d/99-mail.rules`
- **Control requirement:** Configuration must explicitly enforce **`ID_SERIAL}=="mail"`**.

**Acceptance Criteria:**
- Audit `/etc/udev/rules.d/99-mail.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

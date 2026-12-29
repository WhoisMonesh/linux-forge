# [Compliance Audit Finding] udev Device Rule: key (udev)

Internal security & reliability review raised finding **AUD-7846** for **udev Device Rule: key (udev)**.

- **Evidence path:** `/etc/udev/rules.d/99-key.rules`
- **Control requirement:** Configuration must explicitly enforce **`ID_SERIAL}=="key"`**.

**Acceptance Criteria:**
- Audit `/etc/udev/rules.d/99-key.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

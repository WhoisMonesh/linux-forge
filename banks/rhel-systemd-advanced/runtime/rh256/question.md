# [Compliance Audit Finding] udev Device Rule: auto (udev)

Internal security & reliability review raised finding **AUD-1998** for **udev Device Rule: auto (udev)**.

- **Evidence path:** `/etc/udev/rules.d/99-auto.rules`
- **Control requirement:** Configuration must explicitly enforce **`ID_SERIAL}=="auto"`**.

**Acceptance Criteria:**
- Audit `/etc/udev/rules.d/99-auto.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

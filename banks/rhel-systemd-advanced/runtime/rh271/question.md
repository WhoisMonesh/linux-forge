# [Compliance Audit Finding] udev Device Rule: cms (udev)

Internal security & reliability review raised finding **AUD-8225** for **udev Device Rule: cms (udev)**.

- **Evidence path:** `/etc/udev/rules.d/99-cms.rules`
- **Control requirement:** Configuration must explicitly enforce **`ID_SERIAL}=="cms"`**.

**Acceptance Criteria:**
- Audit `/etc/udev/rules.d/99-cms.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

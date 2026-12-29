# [Compliance Audit Finding] udev Device Rule: arch (udev)

Internal security & reliability review raised finding **AUD-3822** for **udev Device Rule: arch (udev)**.

- **Evidence path:** `/etc/udev/rules.d/99-arch.rules`
- **Control requirement:** Configuration must explicitly enforce **`ID_SERIAL}=="arch"`**.

**Acceptance Criteria:**
- Audit `/etc/udev/rules.d/99-arch.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

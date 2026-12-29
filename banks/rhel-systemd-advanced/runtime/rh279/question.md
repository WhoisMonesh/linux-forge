# [Compliance Audit Finding] udev Device Rule: edge (udev)

Internal security & reliability review raised finding **AUD-6730** for **udev Device Rule: edge (udev)**.

- **Evidence path:** `/etc/udev/rules.d/99-edge.rules`
- **Control requirement:** Configuration must explicitly enforce **`ID_SERIAL}=="edge"`**.

**Acceptance Criteria:**
- Audit `/etc/udev/rules.d/99-edge.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

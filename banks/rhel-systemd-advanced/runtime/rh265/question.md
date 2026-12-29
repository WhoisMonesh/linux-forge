# [Compliance Audit Finding] udev Device Rule: cart (udev)

Internal security & reliability review raised finding **AUD-9763** for **udev Device Rule: cart (udev)**.

- **Evidence path:** `/etc/udev/rules.d/99-cart.rules`
- **Control requirement:** Configuration must explicitly enforce **`ID_SERIAL}=="cart"`**.

**Acceptance Criteria:**
- Audit `/etc/udev/rules.d/99-cart.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

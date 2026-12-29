# [Compliance Audit Finding] udev Device Rule: bill (udev)

Internal security & reliability review raised finding **AUD-3212** for **udev Device Rule: bill (udev)**.

- **Evidence path:** `/etc/udev/rules.d/99-bill.rules`
- **Control requirement:** Configuration must explicitly enforce **`ID_SERIAL}=="bill"`**.

**Acceptance Criteria:**
- Audit `/etc/udev/rules.d/99-bill.rules`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

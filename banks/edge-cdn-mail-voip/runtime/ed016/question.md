# [Compliance Audit Finding] Postfix Transport Map: calc (postfix)

Internal security & reliability review raised finding **AUD-3869** for **Postfix Transport Map: calc (postfix)**.

- **Evidence path:** `/etc/postfix/maps/calc.cf`
- **Control requirement:** Configuration must explicitly enforce **`calc.corp.internal`**.

**Acceptance Criteria:**
- Audit `/etc/postfix/maps/calc.cf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

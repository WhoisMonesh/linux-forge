# [Compliance Audit Finding] Postfix Transport Map: cart (postfix)

Internal security & reliability review raised finding **AUD-8236** for **Postfix Transport Map: cart (postfix)**.

- **Evidence path:** `/etc/postfix/maps/cart.cf`
- **Control requirement:** Configuration must explicitly enforce **`cart.corp.internal`**.

**Acceptance Criteria:**
- Audit `/etc/postfix/maps/cart.cf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Postfix Transport Map: app (postfix)

Internal security & reliability review raised finding **AUD-7320** for **Postfix Transport Map: app (postfix)**.

- **Evidence path:** `/etc/postfix/maps/app.cf`
- **Control requirement:** Configuration must explicitly enforce **`app.corp.internal`**.

**Acceptance Criteria:**
- Audit `/etc/postfix/maps/app.cf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

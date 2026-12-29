# [Compliance Audit Finding] Postfix Transport Map: batch (postfix)

Internal security & reliability review raised finding **AUD-2527** for **Postfix Transport Map: batch (postfix)**.

- **Evidence path:** `/etc/postfix/maps/batch.cf`
- **Control requirement:** Configuration must explicitly enforce **`batch.corp.internal`**.

**Acceptance Criteria:**
- Audit `/etc/postfix/maps/batch.cf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Postfix Transport Map: adm (postfix)

Internal security & reliability review raised finding **AUD-2155** for **Postfix Transport Map: adm (postfix)**.

- **Evidence path:** `/etc/postfix/maps/adm.cf`
- **Control requirement:** Configuration must explicitly enforce **`adm.corp.internal`**.

**Acceptance Criteria:**
- Audit `/etc/postfix/maps/adm.cf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] Postfix Transport Map: cli (postfix)

Internal security & reliability review raised finding **AUD-1722** for **Postfix Transport Map: cli (postfix)**.

- **Evidence path:** `/etc/postfix/maps/cli.cf`
- **Control requirement:** Configuration must explicitly enforce **`cli.corp.internal`**.

**Acceptance Criteria:**
- Audit `/etc/postfix/maps/cli.cf`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

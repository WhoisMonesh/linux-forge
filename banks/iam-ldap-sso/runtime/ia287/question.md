# [Compliance Audit Finding] PAM Policy Drop-In: flow (pam)

Internal security & reliability review raised finding **AUD-2386** for **PAM Policy Drop-In: flow (pam)**.

- **Evidence path:** `/etc/pam.d/custom-flow`
- **Control requirement:** Configuration must explicitly enforce **`service: flow`**.

**Acceptance Criteria:**
- Audit `/etc/pam.d/custom-flow`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

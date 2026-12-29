# [Compliance Audit Finding] PAM Policy Drop-In: auth (pam)

Internal security & reliability review raised finding **AUD-8839** for **PAM Policy Drop-In: auth (pam)**.

- **Evidence path:** `/etc/pam.d/custom-auth`
- **Control requirement:** Configuration must explicitly enforce **`service: auth`**.

**Acceptance Criteria:**
- Audit `/etc/pam.d/custom-auth`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

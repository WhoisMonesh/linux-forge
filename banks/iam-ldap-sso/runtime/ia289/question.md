# [Compliance Audit Finding] PAM Policy Drop-In: fw (pam)

Internal security & reliability review raised finding **AUD-6088** for **PAM Policy Drop-In: fw (pam)**.

- **Evidence path:** `/etc/pam.d/custom-fw`
- **Control requirement:** Configuration must explicitly enforce **`service: fw`**.

**Acceptance Criteria:**
- Audit `/etc/pam.d/custom-fw`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

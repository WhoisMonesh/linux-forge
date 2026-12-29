# [Compliance Audit Finding] PAM Policy Drop-In: acct (pam)

Internal security & reliability review raised finding **AUD-5830** for **PAM Policy Drop-In: acct (pam)**.

- **Evidence path:** `/etc/pam.d/custom-acct`
- **Control requirement:** Configuration must explicitly enforce **`service: acct`**.

**Acceptance Criteria:**
- Audit `/etc/pam.d/custom-acct`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

# [Compliance Audit Finding] PAM Policy Drop-In: cache (pam)

Internal security & reliability review raised finding **AUD-6104** for **PAM Policy Drop-In: cache (pam)**.

- **Evidence path:** `/etc/pam.d/custom-cache`
- **Control requirement:** Configuration must explicitly enforce **`service: cache`**.

**Acceptance Criteria:**
- Audit `/etc/pam.d/custom-cache`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

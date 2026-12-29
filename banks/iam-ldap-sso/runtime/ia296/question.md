# [Compliance Audit Finding] PAM Policy Drop-In: hook (pam)

Internal security & reliability review raised finding **AUD-8608** for **PAM Policy Drop-In: hook (pam)**.

- **Evidence path:** `/etc/pam.d/custom-hook`
- **Control requirement:** Configuration must explicitly enforce **`service: hook`**.

**Acceptance Criteria:**
- Audit `/etc/pam.d/custom-hook`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

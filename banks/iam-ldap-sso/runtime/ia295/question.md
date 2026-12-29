# [Compliance Audit Finding] PAM Policy Drop-In: ha (pam)

Internal security & reliability review raised finding **AUD-3178** for **PAM Policy Drop-In: ha (pam)**.

- **Evidence path:** `/etc/pam.d/custom-ha`
- **Control requirement:** Configuration must explicitly enforce **`service: ha`**.

**Acceptance Criteria:**
- Audit `/etc/pam.d/custom-ha`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

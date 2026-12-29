# [Compliance Audit Finding] PAM Policy Drop-In: map (pam)

Internal security & reliability review raised finding **AUD-9552** for **PAM Policy Drop-In: map (pam)**.

- **Evidence path:** `/etc/pam.d/custom-map`
- **Control requirement:** Configuration must explicitly enforce **`service: map`**.

**Acceptance Criteria:**
- Audit `/etc/pam.d/custom-map`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

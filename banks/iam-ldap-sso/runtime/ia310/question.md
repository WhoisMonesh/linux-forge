# [Compliance Audit Finding] PAM Policy Drop-In: meta (pam)

Internal security & reliability review raised finding **AUD-7918** for **PAM Policy Drop-In: meta (pam)**.

- **Evidence path:** `/etc/pam.d/custom-meta`
- **Control requirement:** Configuration must explicitly enforce **`service: meta`**.

**Acceptance Criteria:**
- Audit `/etc/pam.d/custom-meta`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

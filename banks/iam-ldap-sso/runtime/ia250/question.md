# [Compliance Audit Finding] PAM Policy Drop-In: adm (pam)

Internal security & reliability review raised finding **AUD-6920** for **PAM Policy Drop-In: adm (pam)**.

- **Evidence path:** `/etc/pam.d/custom-adm`
- **Control requirement:** Configuration must explicitly enforce **`service: adm`**.

**Acceptance Criteria:**
- Audit `/etc/pam.d/custom-adm`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

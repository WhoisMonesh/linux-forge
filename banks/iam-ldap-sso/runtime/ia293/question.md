# [Compliance Audit Finding] PAM Policy Drop-In: grpc (pam)

Internal security & reliability review raised finding **AUD-1044** for **PAM Policy Drop-In: grpc (pam)**.

- **Evidence path:** `/etc/pam.d/custom-grpc`
- **Control requirement:** Configuration must explicitly enforce **`service: grpc`**.

**Acceptance Criteria:**
- Audit `/etc/pam.d/custom-grpc`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.

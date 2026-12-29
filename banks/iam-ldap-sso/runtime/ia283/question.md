# [Change Request] PAM Policy Drop-In: fed (pam)

Production change ticket **CR-7256** requires bringing **`PAM Policy Drop-In: fed (pam)`** back into baseline compliance.

- **Target config:** `/etc/pam.d/custom-fed`
- **Required state:** Must enforce **`service: fed`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pam.d/custom-fed` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

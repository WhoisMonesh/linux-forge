# [Change Request] PAM Policy Drop-In: cms (pam)

Production change ticket **CR-9322** requires bringing **`PAM Policy Drop-In: cms (pam)`** back into baseline compliance.

- **Target config:** `/etc/pam.d/custom-cms`
- **Required state:** Must enforce **`service: cms`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pam.d/custom-cms` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

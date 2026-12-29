# [Change Request] PAM Policy Drop-In: flag (pam)

Production change ticket **CR-1569** requires bringing **`PAM Policy Drop-In: flag (pam)`** back into baseline compliance.

- **Target config:** `/etc/pam.d/custom-flag`
- **Required state:** Must enforce **`service: flag`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pam.d/custom-flag` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

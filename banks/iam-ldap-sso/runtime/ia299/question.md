# [Change Request] PAM Policy Drop-In: idx (pam)

Production change ticket **CR-7958** requires bringing **`PAM Policy Drop-In: idx (pam)`** back into baseline compliance.

- **Target config:** `/etc/pam.d/custom-idx`
- **Required state:** Must enforce **`service: idx`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pam.d/custom-idx` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

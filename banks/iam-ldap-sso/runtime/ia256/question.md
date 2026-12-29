# [Change Request] PAM Policy Drop-In: auto (pam)

Production change ticket **CR-5670** requires bringing **`PAM Policy Drop-In: auto (pam)`** back into baseline compliance.

- **Target config:** `/etc/pam.d/custom-auto`
- **Required state:** Must enforce **`service: auto`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pam.d/custom-auto` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

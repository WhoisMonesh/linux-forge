# [Change Request] PAM Policy Drop-In: docs (pam)

Production change ticket **CR-8891** requires bringing **`PAM Policy Drop-In: docs (pam)`** back into baseline compliance.

- **Target config:** `/etc/pam.d/custom-docs`
- **Required state:** Must enforce **`service: docs`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pam.d/custom-docs` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

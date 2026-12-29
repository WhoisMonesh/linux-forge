# [Change Request] PAM Policy Drop-In: core (pam)

Production change ticket **CR-9875** requires bringing **`PAM Policy Drop-In: core (pam)`** back into baseline compliance.

- **Target config:** `/etc/pam.d/custom-core`
- **Required state:** Must enforce **`service: core`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pam.d/custom-core` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

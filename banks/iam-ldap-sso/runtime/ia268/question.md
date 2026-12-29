# [Change Request] PAM Policy Drop-In: chat (pam)

Production change ticket **CR-2108** requires bringing **`PAM Policy Drop-In: chat (pam)`** back into baseline compliance.

- **Target config:** `/etc/pam.d/custom-chat`
- **Required state:** Must enforce **`service: chat`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pam.d/custom-chat` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

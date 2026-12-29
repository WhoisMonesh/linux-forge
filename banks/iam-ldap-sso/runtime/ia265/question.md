# [Change Request] PAM Policy Drop-In: cart (pam)

Production change ticket **CR-6034** requires bringing **`PAM Policy Drop-In: cart (pam)`** back into baseline compliance.

- **Target config:** `/etc/pam.d/custom-cart`
- **Required state:** Must enforce **`service: cart`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/pam.d/custom-cart` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.

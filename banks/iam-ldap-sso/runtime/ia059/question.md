# [On-Call Handoff] LDAP OU/User LDIF: mail (ldap)

Previous on-call escalated **LDAP OU/User LDIF: mail (ldap)** (`IA059`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/ldap/ldif/mail.ldif`
- **Goal:** Ensure **`uid=mail,ou=users`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/ldap/ldif/mail.ldif` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

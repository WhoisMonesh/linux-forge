# [On-Call Handoff] LDAP OU/User LDIF: inv (ldap)

Previous on-call escalated **LDAP OU/User LDIF: inv (ldap)** (`IA054`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/ldap/ldif/inv.ldif`
- **Goal:** Ensure **`uid=inv,ou=users`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/ldap/ldif/inv.ldif` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

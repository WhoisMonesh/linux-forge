# [On-Call Handoff] LDAP OU/User LDIF: db (ldap)

Previous on-call escalated **LDAP OU/User LDIF: db (ldap)** (`IA028`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/ldap/ldif/db.ldif`
- **Goal:** Ensure **`uid=db,ou=users`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/ldap/ldif/db.ldif` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

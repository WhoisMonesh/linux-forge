# [On-Call Handoff] LDAP OU/User LDIF: exp (ldap)

Previous on-call escalated **LDAP OU/User LDIF: exp (ldap)** (`IA034`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/ldap/ldif/exp.ldif`
- **Goal:** Ensure **`uid=exp,ou=users`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/ldap/ldif/exp.ldif` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

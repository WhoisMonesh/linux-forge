# [On-Call Handoff] LDAP OU/User LDIF: bak (ldap)

Previous on-call escalated **LDAP OU/User LDIF: bak (ldap)** (`IA009`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/ldap/ldif/bak.ldif`
- **Goal:** Ensure **`uid=bak,ou=users`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/ldap/ldif/bak.ldif` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

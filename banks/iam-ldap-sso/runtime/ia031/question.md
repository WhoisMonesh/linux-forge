# [On-Call Handoff] LDAP OU/User LDIF: edge (ldap)

Previous on-call escalated **LDAP OU/User LDIF: edge (ldap)** (`IA031`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/ldap/ldif/edge.ldif`
- **Goal:** Ensure **`uid=edge,ou=users`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/ldap/ldif/edge.ldif` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

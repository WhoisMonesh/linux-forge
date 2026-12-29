# [On-Call Handoff] LDAP OU/User LDIF: cdn (ldap)

Previous on-call escalated **LDAP OU/User LDIF: cdn (ldap)** (`IA018`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/ldap/ldif/cdn.ldif`
- **Goal:** Ensure **`uid=cdn,ou=users`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/ldap/ldif/cdn.ldif` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

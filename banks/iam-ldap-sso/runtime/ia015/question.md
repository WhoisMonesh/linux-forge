# [On-Call Handoff] LDAP OU/User LDIF: cache (ldap)

Previous on-call escalated **LDAP OU/User LDIF: cache (ldap)** (`IA015`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/ldap/ldif/cache.ldif`
- **Goal:** Ensure **`uid=cache,ou=users`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/ldap/ldif/cache.ldif` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

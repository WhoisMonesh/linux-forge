# [On-Call Handoff] LDAP OU/User LDIF: meta (ldap)

Previous on-call escalated **LDAP OU/User LDIF: meta (ldap)** (`IA062`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/ldap/ldif/meta.ldif`
- **Goal:** Ensure **`uid=meta,ou=users`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/ldap/ldif/meta.ldif` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

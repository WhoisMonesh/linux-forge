# [On-Call Handoff] LDAP OU/User LDIF: cron (ldap)

Previous on-call escalated **LDAP OU/User LDIF: cron (ldap)** (`IA026`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/ldap/ldif/cron.ldif`
- **Goal:** Ensure **`uid=cron,ou=users`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/ldap/ldif/cron.ldif` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

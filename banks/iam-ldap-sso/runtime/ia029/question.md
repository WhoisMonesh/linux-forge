# [On-Call Handoff] LDAP OU/User LDIF: dns (ldap)

Previous on-call escalated **LDAP OU/User LDIF: dns (ldap)** (`IA029`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/ldap/ldif/dns.ldif`
- **Goal:** Ensure **`uid=dns,ou=users`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/ldap/ldif/dns.ldif` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

# [SEV-2 Alert] LDAP OU/User LDIF: git (ldap)

Automated health checks flagged **LDAP OU/User LDIF: git (ldap)** (`IA043`) after a routine config audit.

- **Affected file:** `/etc/ldap/ldif/git.ldif`
- **Symptom:** Service compliance verification failed because the expected setting **`uid=git,ou=users`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/ldap/ldif/git.ldif` and remediate the faulty directive so **`uid=git,ou=users`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] LDAP OU/User LDIF: core (ldap)

Automated health checks flagged **LDAP OU/User LDIF: core (ldap)** (`IA024`) after a routine config audit.

- **Affected file:** `/etc/ldap/ldif/core.ldif`
- **Symptom:** Service compliance verification failed because the expected setting **`uid=core,ou=users`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/ldap/ldif/core.ldif` and remediate the faulty directive so **`uid=core,ou=users`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

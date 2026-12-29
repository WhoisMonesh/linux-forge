# [SEV-2 Alert] LDAP OU/User LDIF: auth (ldap)

Automated health checks flagged **LDAP OU/User LDIF: auth (ldap)** (`IA007`) after a routine config audit.

- **Affected file:** `/etc/ldap/ldif/auth.ldif`
- **Symptom:** Service compliance verification failed because the expected setting **`uid=auth,ou=users`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/ldap/ldif/auth.ldif` and remediate the faulty directive so **`uid=auth,ou=users`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

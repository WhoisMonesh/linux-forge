# [SEV-2 Alert] LDAP OU/User LDIF: docs (ldap)

Automated health checks flagged **LDAP OU/User LDIF: docs (ldap)** (`IA030`) after a routine config audit.

- **Affected file:** `/etc/ldap/ldif/docs.ldif`
- **Symptom:** Service compliance verification failed because the expected setting **`uid=docs,ou=users`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/ldap/ldif/docs.ldif` and remediate the faulty directive so **`uid=docs,ou=users`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] LDAP OU/User LDIF: cms (ldap)

Automated health checks flagged **LDAP OU/User LDIF: cms (ldap)** (`IA023`) after a routine config audit.

- **Affected file:** `/etc/ldap/ldif/cms.ldif`
- **Symptom:** Service compliance verification failed because the expected setting **`uid=cms,ou=users`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/ldap/ldif/cms.ldif` and remediate the faulty directive so **`uid=cms,ou=users`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

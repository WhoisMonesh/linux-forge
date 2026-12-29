# [SEV-2 Alert] LDAP OU/User LDIF: iam (ldap)

Automated health checks flagged **LDAP OU/User LDIF: iam (ldap)** (`IA050`) after a routine config audit.

- **Affected file:** `/etc/ldap/ldif/iam.ldif`
- **Symptom:** Service compliance verification failed because the expected setting **`uid=iam,ou=users`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/ldap/ldif/iam.ldif` and remediate the faulty directive so **`uid=iam,ou=users`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

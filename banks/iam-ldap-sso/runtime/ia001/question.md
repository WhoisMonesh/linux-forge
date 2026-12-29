# [SEV-2 Alert] LDAP OU/User LDIF: acct (ldap)

Automated health checks flagged **LDAP OU/User LDIF: acct (ldap)** (`IA001`) after a routine config audit.

- **Affected file:** `/etc/ldap/ldif/acct.ldif`
- **Symptom:** Service compliance verification failed because the expected setting **`uid=acct,ou=users`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/ldap/ldif/acct.ldif` and remediate the faulty directive so **`uid=acct,ou=users`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

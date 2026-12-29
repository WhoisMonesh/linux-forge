# [SEV-2 Alert] LDAP OU/User LDIF: form (ldap)

Automated health checks flagged **LDAP OU/User LDIF: form (ldap)** (`IA040`) after a routine config audit.

- **Affected file:** `/etc/ldap/ldif/form.ldif`
- **Symptom:** Service compliance verification failed because the expected setting **`uid=form,ou=users`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/ldap/ldif/form.ldif` and remediate the faulty directive so **`uid=form,ou=users`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] LDAP OU/User LDIF: map (ldap)

Automated health checks flagged **LDAP OU/User LDIF: map (ldap)** (`IA060`) after a routine config audit.

- **Affected file:** `/etc/ldap/ldif/map.ldif`
- **Symptom:** Service compliance verification failed because the expected setting **`uid=map,ou=users`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/ldap/ldif/map.ldif` and remediate the faulty directive so **`uid=map,ou=users`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

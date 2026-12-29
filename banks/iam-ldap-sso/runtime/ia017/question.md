# [SEV-2 Alert] LDAP OU/User LDIF: cart (ldap)

Automated health checks flagged **LDAP OU/User LDIF: cart (ldap)** (`IA017`) after a routine config audit.

- **Affected file:** `/etc/ldap/ldif/cart.ldif`
- **Symptom:** Service compliance verification failed because the expected setting **`uid=cart,ou=users`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/ldap/ldif/cart.ldif` and remediate the faulty directive so **`uid=cart,ou=users`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

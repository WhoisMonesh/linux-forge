# [SEV-2 Alert] Kerberos Realm Config: cart (krb5)

Automated health checks flagged **Kerberos Realm Config: cart (krb5)** (`IA079`) after a routine config audit.

- **Affected file:** `/etc/krb5.conf.d/cart.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`CART.INTERNAL`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/krb5.conf.d/cart.conf` and remediate the faulty directive so **`CART.INTERNAL`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

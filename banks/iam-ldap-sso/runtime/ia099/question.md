# [SEV-2 Alert] Kerberos Realm Config: fin (krb5)

Automated health checks flagged **Kerberos Realm Config: fin (krb5)** (`IA099`) after a routine config audit.

- **Affected file:** `/etc/krb5.conf.d/fin.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`FIN.INTERNAL`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/krb5.conf.d/fin.conf` and remediate the faulty directive so **`FIN.INTERNAL`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

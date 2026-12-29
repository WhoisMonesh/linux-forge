# [SEV-2 Alert] Kerberos Realm Config: evt (krb5)

Automated health checks flagged **Kerberos Realm Config: evt (krb5)** (`IA095`) after a routine config audit.

- **Affected file:** `/etc/krb5.conf.d/evt.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`EVT.INTERNAL`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/krb5.conf.d/evt.conf` and remediate the faulty directive so **`EVT.INTERNAL`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

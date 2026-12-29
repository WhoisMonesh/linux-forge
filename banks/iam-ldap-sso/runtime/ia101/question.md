# [SEV-2 Alert] Kerberos Realm Config: flow (krb5)

Automated health checks flagged **Kerberos Realm Config: flow (krb5)** (`IA101`) after a routine config audit.

- **Affected file:** `/etc/krb5.conf.d/flow.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`FLOW.INTERNAL`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/krb5.conf.d/flow.conf` and remediate the faulty directive so **`FLOW.INTERNAL`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

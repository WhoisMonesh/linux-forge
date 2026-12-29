# [SEV-2 Alert] Kerberos Realm Config: cron (krb5)

Automated health checks flagged **Kerberos Realm Config: cron (krb5)** (`IA088`) after a routine config audit.

- **Affected file:** `/etc/krb5.conf.d/cron.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`CRON.INTERNAL`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/krb5.conf.d/cron.conf` and remediate the faulty directive so **`CRON.INTERNAL`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

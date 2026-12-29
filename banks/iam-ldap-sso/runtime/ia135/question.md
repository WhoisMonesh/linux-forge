# [SEV-2 Alert] SSSD Domain Profile: bill (sssd)

Automated health checks flagged **SSSD Domain Profile: bill (sssd)** (`IA135`) after a routine config audit.

- **Affected file:** `/etc/sssd/conf.d/bill.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`[domain/bill.internal]`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/sssd/conf.d/bill.conf` and remediate the faulty directive so **`[domain/bill.internal]`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

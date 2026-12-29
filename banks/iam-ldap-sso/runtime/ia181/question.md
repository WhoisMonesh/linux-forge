# [SEV-2 Alert] SSSD Domain Profile: kiosk (sssd)

Automated health checks flagged **SSSD Domain Profile: kiosk (sssd)** (`IA181`) after a routine config audit.

- **Affected file:** `/etc/sssd/conf.d/kiosk.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`[domain/kiosk.internal]`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/sssd/conf.d/kiosk.conf` and remediate the faulty directive so **`[domain/kiosk.internal]`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

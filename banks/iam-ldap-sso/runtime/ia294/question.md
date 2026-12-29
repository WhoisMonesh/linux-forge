# [SEV-2 Alert] PAM Policy Drop-In: gw (pam)

Automated health checks flagged **PAM Policy Drop-In: gw (pam)** (`IA294`) after a routine config audit.

- **Affected file:** `/etc/pam.d/custom-gw`
- **Symptom:** Service compliance verification failed because the expected setting **`service: gw`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pam.d/custom-gw` and remediate the faulty directive so **`service: gw`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

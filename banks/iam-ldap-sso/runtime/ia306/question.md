# [SEV-2 Alert] PAM Policy Drop-In: log (pam)

Automated health checks flagged **PAM Policy Drop-In: log (pam)** (`IA306`) after a routine config audit.

- **Affected file:** `/etc/pam.d/custom-log`
- **Symptom:** Service compliance verification failed because the expected setting **`service: log`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pam.d/custom-log` and remediate the faulty directive so **`service: log`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

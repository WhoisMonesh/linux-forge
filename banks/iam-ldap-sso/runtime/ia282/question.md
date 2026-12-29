# [SEV-2 Alert] PAM Policy Drop-In: exp (pam)

Automated health checks flagged **PAM Policy Drop-In: exp (pam)** (`IA282`) after a routine config audit.

- **Affected file:** `/etc/pam.d/custom-exp`
- **Symptom:** Service compliance verification failed because the expected setting **`service: exp`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pam.d/custom-exp` and remediate the faulty directive so **`service: exp`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

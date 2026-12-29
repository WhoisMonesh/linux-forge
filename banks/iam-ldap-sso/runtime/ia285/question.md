# [SEV-2 Alert] PAM Policy Drop-In: fin (pam)

Automated health checks flagged **PAM Policy Drop-In: fin (pam)** (`IA285`) after a routine config audit.

- **Affected file:** `/etc/pam.d/custom-fin`
- **Symptom:** Service compliance verification failed because the expected setting **`service: fin`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pam.d/custom-fin` and remediate the faulty directive so **`service: fin`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

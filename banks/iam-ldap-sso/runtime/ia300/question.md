# [SEV-2 Alert] PAM Policy Drop-In: img (pam)

Automated health checks flagged **PAM Policy Drop-In: img (pam)** (`IA300`) after a routine config audit.

- **Affected file:** `/etc/pam.d/custom-img`
- **Symptom:** Service compliance verification failed because the expected setting **`service: img`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pam.d/custom-img` and remediate the faulty directive so **`service: img`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

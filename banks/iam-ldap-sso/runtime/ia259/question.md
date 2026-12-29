# [SEV-2 Alert] PAM Policy Drop-In: bill (pam)

Automated health checks flagged **PAM Policy Drop-In: bill (pam)** (`IA259`) after a routine config audit.

- **Affected file:** `/etc/pam.d/custom-bill`
- **Symptom:** Service compliance verification failed because the expected setting **`service: bill`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pam.d/custom-bill` and remediate the faulty directive so **`service: bill`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

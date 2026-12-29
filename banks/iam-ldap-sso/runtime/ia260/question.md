# [SEV-2 Alert] PAM Policy Drop-In: blob (pam)

Automated health checks flagged **PAM Policy Drop-In: blob (pam)** (`IA260`) after a routine config audit.

- **Affected file:** `/etc/pam.d/custom-blob`
- **Symptom:** Service compliance verification failed because the expected setting **`service: blob`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pam.d/custom-blob` and remediate the faulty directive so **`service: blob`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

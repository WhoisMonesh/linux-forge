# [SEV-2 Alert] PAM Policy Drop-In: bak (pam)

Automated health checks flagged **PAM Policy Drop-In: bak (pam)** (`IA257`) after a routine config audit.

- **Affected file:** `/etc/pam.d/custom-bak`
- **Symptom:** Service compliance verification failed because the expected setting **`service: bak`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pam.d/custom-bak` and remediate the faulty directive so **`service: bak`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

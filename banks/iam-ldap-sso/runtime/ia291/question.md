# [SEV-2 Alert] PAM Policy Drop-In: git (pam)

Automated health checks flagged **PAM Policy Drop-In: git (pam)** (`IA291`) after a routine config audit.

- **Affected file:** `/etc/pam.d/custom-git`
- **Symptom:** Service compliance verification failed because the expected setting **`service: git`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pam.d/custom-git` and remediate the faulty directive so **`service: git`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

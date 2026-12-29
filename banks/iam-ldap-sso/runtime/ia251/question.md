# [SEV-2 Alert] PAM Policy Drop-In: alert (pam)

Automated health checks flagged **PAM Policy Drop-In: alert (pam)** (`IA251`) after a routine config audit.

- **Affected file:** `/etc/pam.d/custom-alert`
- **Symptom:** Service compliance verification failed because the expected setting **`service: alert`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pam.d/custom-alert` and remediate the faulty directive so **`service: alert`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

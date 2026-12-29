# [SEV-2 Alert] PAM Policy Drop-In: mesh (pam)

Automated health checks flagged **PAM Policy Drop-In: mesh (pam)** (`IA309`) after a routine config audit.

- **Affected file:** `/etc/pam.d/custom-mesh`
- **Symptom:** Service compliance verification failed because the expected setting **`service: mesh`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pam.d/custom-mesh` and remediate the faulty directive so **`service: mesh`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

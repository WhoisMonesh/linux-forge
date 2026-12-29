# [SEV-2 Alert] PAM Policy Drop-In: dns (pam)

Automated health checks flagged **PAM Policy Drop-In: dns (pam)** (`IA277`) after a routine config audit.

- **Affected file:** `/etc/pam.d/custom-dns`
- **Symptom:** Service compliance verification failed because the expected setting **`service: dns`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pam.d/custom-dns` and remediate the faulty directive so **`service: dns`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

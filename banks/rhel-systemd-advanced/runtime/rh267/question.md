# [SEV-2 Alert] udev Device Rule: cert (udev)

Automated health checks flagged **udev Device Rule: cert (udev)** (`RH267`) after a routine config audit.

- **Affected file:** `/etc/udev/rules.d/99-cert.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`ID_SERIAL}=="cert"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/udev/rules.d/99-cert.rules` and remediate the faulty directive so **`ID_SERIAL}=="cert"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

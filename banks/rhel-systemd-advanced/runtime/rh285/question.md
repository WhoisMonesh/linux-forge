# [SEV-2 Alert] udev Device Rule: fin (udev)

Automated health checks flagged **udev Device Rule: fin (udev)** (`RH285`) after a routine config audit.

- **Affected file:** `/etc/udev/rules.d/99-fin.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`ID_SERIAL}=="fin"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/udev/rules.d/99-fin.rules` and remediate the faulty directive so **`ID_SERIAL}=="fin"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

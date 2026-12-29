# [SEV-2 Alert] udev Device Rule: boot (udev)

Automated health checks flagged **udev Device Rule: boot (udev)** (`RH261`) after a routine config audit.

- **Affected file:** `/etc/udev/rules.d/99-boot.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`ID_SERIAL}=="boot"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/udev/rules.d/99-boot.rules` and remediate the faulty directive so **`ID_SERIAL}=="boot"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

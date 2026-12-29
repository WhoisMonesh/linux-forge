# [SEV-2 Alert] udev Device Rule: cdn (udev)

Automated health checks flagged **udev Device Rule: cdn (udev)** (`RH266`) after a routine config audit.

- **Affected file:** `/etc/udev/rules.d/99-cdn.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`ID_SERIAL}=="cdn"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/udev/rules.d/99-cdn.rules` and remediate the faulty directive so **`ID_SERIAL}=="cdn"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

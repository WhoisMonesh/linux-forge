# [SEV-2 Alert] udev Device Rule: map (udev)

Automated health checks flagged **udev Device Rule: map (udev)** (`RH308`) after a routine config audit.

- **Affected file:** `/etc/udev/rules.d/99-map.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`ID_SERIAL}=="map"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/udev/rules.d/99-map.rules` and remediate the faulty directive so **`ID_SERIAL}=="map"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] udev Device Rule: db (udev)

Automated health checks flagged **udev Device Rule: db (udev)** (`RH276`) after a routine config audit.

- **Affected file:** `/etc/udev/rules.d/99-db.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`ID_SERIAL}=="db"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/udev/rules.d/99-db.rules` and remediate the faulty directive so **`ID_SERIAL}=="db"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

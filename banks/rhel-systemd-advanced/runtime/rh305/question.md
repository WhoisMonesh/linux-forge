# [SEV-2 Alert] udev Device Rule: kiosk (udev)

Automated health checks flagged **udev Device Rule: kiosk (udev)** (`RH305`) after a routine config audit.

- **Affected file:** `/etc/udev/rules.d/99-kiosk.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`ID_SERIAL}=="kiosk"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/udev/rules.d/99-kiosk.rules` and remediate the faulty directive so **`ID_SERIAL}=="kiosk"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

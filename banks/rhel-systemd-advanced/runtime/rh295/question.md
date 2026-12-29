# [SEV-2 Alert] udev Device Rule: ha (udev)

Automated health checks flagged **udev Device Rule: ha (udev)** (`RH295`) after a routine config audit.

- **Affected file:** `/etc/udev/rules.d/99-ha.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`ID_SERIAL}=="ha"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/udev/rules.d/99-ha.rules` and remediate the faulty directive so **`ID_SERIAL}=="ha"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

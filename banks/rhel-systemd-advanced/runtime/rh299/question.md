# [SEV-2 Alert] udev Device Rule: idx (udev)

Automated health checks flagged **udev Device Rule: idx (udev)** (`RH299`) after a routine config audit.

- **Affected file:** `/etc/udev/rules.d/99-idx.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`ID_SERIAL}=="idx"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/udev/rules.d/99-idx.rules` and remediate the faulty directive so **`ID_SERIAL}=="idx"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

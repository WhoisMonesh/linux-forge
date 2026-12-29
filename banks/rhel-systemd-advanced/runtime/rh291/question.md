# [SEV-2 Alert] udev Device Rule: git (udev)

Automated health checks flagged **udev Device Rule: git (udev)** (`RH291`) after a routine config audit.

- **Affected file:** `/etc/udev/rules.d/99-git.rules`
- **Symptom:** Service compliance verification failed because the expected setting **`ID_SERIAL}=="git"`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/udev/rules.d/99-git.rules` and remediate the faulty directive so **`ID_SERIAL}=="git"`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

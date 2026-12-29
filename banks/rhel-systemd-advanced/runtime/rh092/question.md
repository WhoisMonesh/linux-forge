# [SEV-2 Alert] Systemd .path Unit: docs (path)

Automated health checks flagged **Systemd .path Unit: docs (path)** (`RH092`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/watch-docs.path`
- **Symptom:** Service compliance verification failed because the expected setting **`PathChanged=/opt/watch/docs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/watch-docs.path` and remediate the faulty directive so **`PathChanged=/opt/watch/docs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

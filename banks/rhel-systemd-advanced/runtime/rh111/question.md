# [SEV-2 Alert] Systemd .path Unit: hr (path)

Automated health checks flagged **Systemd .path Unit: hr (path)** (`RH111`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/watch-hr.path`
- **Symptom:** Service compliance verification failed because the expected setting **`PathChanged=/opt/watch/hr`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/watch-hr.path` and remediate the faulty directive so **`PathChanged=/opt/watch/hr`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

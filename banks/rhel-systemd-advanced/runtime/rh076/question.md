# [SEV-2 Alert] Systemd .path Unit: bus (path)

Automated health checks flagged **Systemd .path Unit: bus (path)** (`RH076`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/watch-bus.path`
- **Symptom:** Service compliance verification failed because the expected setting **`PathChanged=/opt/watch/bus`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/watch-bus.path` and remediate the faulty directive so **`PathChanged=/opt/watch/bus`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Systemd .path Unit: geo (path)

Automated health checks flagged **Systemd .path Unit: geo (path)** (`RH104`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/watch-geo.path`
- **Symptom:** Service compliance verification failed because the expected setting **`PathChanged=/opt/watch/geo`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/watch-geo.path` and remediate the faulty directive so **`PathChanged=/opt/watch/geo`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

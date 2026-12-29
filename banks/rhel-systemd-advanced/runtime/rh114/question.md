# [SEV-2 Alert] Systemd .path Unit: img (path)

Automated health checks flagged **Systemd .path Unit: img (path)** (`RH114`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/watch-img.path`
- **Symptom:** Service compliance verification failed because the expected setting **`PathChanged=/opt/watch/img`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/watch-img.path` and remediate the faulty directive so **`PathChanged=/opt/watch/img`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

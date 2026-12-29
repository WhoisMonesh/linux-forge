# [SEV-2 Alert] Systemd .path Unit: key (path)

Automated health checks flagged **Systemd .path Unit: key (path)** (`RH118`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/watch-key.path`
- **Symptom:** Service compliance verification failed because the expected setting **`PathChanged=/opt/watch/key`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/watch-key.path` and remediate the faulty directive so **`PathChanged=/opt/watch/key`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

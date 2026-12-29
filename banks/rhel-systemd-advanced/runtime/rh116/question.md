# [SEV-2 Alert] Systemd .path Unit: inv (path)

Automated health checks flagged **Systemd .path Unit: inv (path)** (`RH116`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/watch-inv.path`
- **Symptom:** Service compliance verification failed because the expected setting **`PathChanged=/opt/watch/inv`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/watch-inv.path` and remediate the faulty directive so **`PathChanged=/opt/watch/inv`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

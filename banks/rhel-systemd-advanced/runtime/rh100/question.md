# [SEV-2 Alert] Systemd .path Unit: flag (path)

Automated health checks flagged **Systemd .path Unit: flag (path)** (`RH100`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/watch-flag.path`
- **Symptom:** Service compliance verification failed because the expected setting **`PathChanged=/opt/watch/flag`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/watch-flag.path` and remediate the faulty directive so **`PathChanged=/opt/watch/flag`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Systemd .path Unit: db (path)

Automated health checks flagged **Systemd .path Unit: db (path)** (`RH090`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/watch-db.path`
- **Symptom:** Service compliance verification failed because the expected setting **`PathChanged=/opt/watch/db`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/watch-db.path` and remediate the faulty directive so **`PathChanged=/opt/watch/db`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

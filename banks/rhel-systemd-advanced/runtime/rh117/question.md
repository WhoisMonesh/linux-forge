# [SEV-2 Alert] Systemd .path Unit: job (path)

Automated health checks flagged **Systemd .path Unit: job (path)** (`RH117`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/watch-job.path`
- **Symptom:** Service compliance verification failed because the expected setting **`PathChanged=/opt/watch/job`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/watch-job.path` and remediate the faulty directive so **`PathChanged=/opt/watch/job`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

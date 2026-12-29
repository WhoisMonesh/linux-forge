# [SEV-2 Alert] Systemd .path Unit: cli (path)

Automated health checks flagged **Systemd .path Unit: cli (path)** (`RH084`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/watch-cli.path`
- **Symptom:** Service compliance verification failed because the expected setting **`PathChanged=/opt/watch/cli`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/watch-cli.path` and remediate the faulty directive so **`PathChanged=/opt/watch/cli`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

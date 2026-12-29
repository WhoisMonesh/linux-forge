# [SEV-2 Alert] Systemd .path Unit: acct (path)

Automated health checks flagged **Systemd .path Unit: acct (path)** (`RH063`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/watch-acct.path`
- **Symptom:** Service compliance verification failed because the expected setting **`PathChanged=/opt/watch/acct`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/watch-acct.path` and remediate the faulty directive so **`PathChanged=/opt/watch/acct`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

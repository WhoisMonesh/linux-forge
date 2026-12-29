# [SEV-2 Alert] Systemd .path Unit: chat (path)

Automated health checks flagged **Systemd .path Unit: chat (path)** (`RH082`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/watch-chat.path`
- **Symptom:** Service compliance verification failed because the expected setting **`PathChanged=/opt/watch/chat`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/watch-chat.path` and remediate the faulty directive so **`PathChanged=/opt/watch/chat`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

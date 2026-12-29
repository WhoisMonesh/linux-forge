# [SEV-2 Alert] Systemd .socket Unit: evt (socket)

Automated health checks flagged **Systemd .socket Unit: evt (socket)** (`RH033`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/sock-evt.socket`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenStream=9432`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/sock-evt.socket` and remediate the faulty directive so **`ListenStream=9432`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

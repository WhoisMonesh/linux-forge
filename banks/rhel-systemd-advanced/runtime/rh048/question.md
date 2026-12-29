# [SEV-2 Alert] Systemd .socket Unit: hook (socket)

Automated health checks flagged **Systemd .socket Unit: hook (socket)** (`RH048`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/sock-hook.socket`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenStream=9447`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/sock-hook.socket` and remediate the faulty directive so **`ListenStream=9447`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

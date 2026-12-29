# [SEV-2 Alert] Systemd .socket Unit: ha (socket)

Automated health checks flagged **Systemd .socket Unit: ha (socket)** (`RH047`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/sock-ha.socket`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenStream=9446`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/sock-ha.socket` and remediate the faulty directive so **`ListenStream=9446`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

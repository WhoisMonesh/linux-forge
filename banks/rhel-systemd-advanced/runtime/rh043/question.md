# [SEV-2 Alert] Systemd .socket Unit: git (socket)

Automated health checks flagged **Systemd .socket Unit: git (socket)** (`RH043`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/sock-git.socket`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenStream=9442`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/sock-git.socket` and remediate the faulty directive so **`ListenStream=9442`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Systemd .socket Unit: form (socket)

Automated health checks flagged **Systemd .socket Unit: form (socket)** (`RH040`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/sock-form.socket`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenStream=9439`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/sock-form.socket` and remediate the faulty directive so **`ListenStream=9439`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Systemd .socket Unit: auto (socket)

Automated health checks flagged **Systemd .socket Unit: auto (socket)** (`RH008`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/sock-auto.socket`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenStream=9407`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/sock-auto.socket` and remediate the faulty directive so **`ListenStream=9407`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

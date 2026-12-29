# [SEV-2 Alert] Systemd .socket Unit: etl (socket)

Automated health checks flagged **Systemd .socket Unit: etl (socket)** (`RH032`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/sock-etl.socket`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenStream=9431`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/sock-etl.socket` and remediate the faulty directive so **`ListenStream=9431`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

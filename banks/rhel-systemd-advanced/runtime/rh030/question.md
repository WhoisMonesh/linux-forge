# [SEV-2 Alert] Systemd .socket Unit: docs (socket)

Automated health checks flagged **Systemd .socket Unit: docs (socket)** (`RH030`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/sock-docs.socket`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenStream=9429`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/sock-docs.socket` and remediate the faulty directive so **`ListenStream=9429`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

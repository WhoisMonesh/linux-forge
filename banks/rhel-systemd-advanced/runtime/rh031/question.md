# [SEV-2 Alert] Systemd .socket Unit: edge (socket)

Automated health checks flagged **Systemd .socket Unit: edge (socket)** (`RH031`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/sock-edge.socket`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenStream=9430`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/sock-edge.socket` and remediate the faulty directive so **`ListenStream=9430`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

# [SEV-2 Alert] Systemd .path Unit: edge (path)

Automated health checks flagged **Systemd .path Unit: edge (path)** (`RH093`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/watch-edge.path`
- **Symptom:** Service compliance verification failed because the expected setting **`PathChanged=/opt/watch/edge`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/watch-edge.path` and remediate the faulty directive so **`PathChanged=/opt/watch/edge`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

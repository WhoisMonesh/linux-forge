# [SEV-2 Alert] Systemd .socket Unit: grpc (socket)

Automated health checks flagged **Systemd .socket Unit: grpc (socket)** (`RH045`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/sock-grpc.socket`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenStream=9444`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/sock-grpc.socket` and remediate the faulty directive so **`ListenStream=9444`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

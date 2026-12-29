# [SEV-2 Alert] Systemd .socket Unit: cart (socket)

Automated health checks flagged **Systemd .socket Unit: cart (socket)** (`RH017`) after a routine config audit.

- **Affected file:** `/etc/systemd/system/sock-cart.socket`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenStream=9416`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/systemd/system/sock-cart.socket` and remediate the faulty directive so **`ListenStream=9416`** is active.
- Keep the surrounding configuration structure intact and validate before grading.

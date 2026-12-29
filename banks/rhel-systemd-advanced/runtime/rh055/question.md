# [On-Call Handoff] Systemd .socket Unit: job (socket)

Previous on-call escalated **Systemd .socket Unit: job (socket)** (`RH055`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/sock-job.socket`
- **Goal:** Ensure **`ListenStream=9454`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/sock-job.socket` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

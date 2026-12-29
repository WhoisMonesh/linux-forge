# [On-Call Handoff] Systemd .socket Unit: gw (socket)

Previous on-call escalated **Systemd .socket Unit: gw (socket)** (`RH046`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/sock-gw.socket`
- **Goal:** Ensure **`ListenStream=9445`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/sock-gw.socket` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

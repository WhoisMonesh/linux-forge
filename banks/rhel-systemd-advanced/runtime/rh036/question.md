# [On-Call Handoff] Systemd .socket Unit: file (socket)

Previous on-call escalated **Systemd .socket Unit: file (socket)** (`RH036`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/sock-file.socket`
- **Goal:** Ensure **`ListenStream=9435`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/sock-file.socket` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

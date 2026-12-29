# [On-Call Handoff] Systemd .socket Unit: cache (socket)

Previous on-call escalated **Systemd .socket Unit: cache (socket)** (`RH015`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/sock-cache.socket`
- **Goal:** Ensure **`ListenStream=9414`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/sock-cache.socket` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.

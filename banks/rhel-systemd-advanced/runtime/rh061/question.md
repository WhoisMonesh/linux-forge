# [On-Call Handoff] Systemd .socket Unit: mesh (socket)

Previous on-call escalated **Systemd .socket Unit: mesh (socket)** (`RH061`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/systemd/system/sock-mesh.socket`
- **Goal:** Ensure **`ListenStream=9460`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/systemd/system/sock-mesh.socket` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
